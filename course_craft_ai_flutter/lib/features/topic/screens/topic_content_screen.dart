import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';

class TopicContentScreen extends StatefulWidget {
  final int userId;
  final int topicId;

  const TopicContentScreen({
    super.key,
    required this.userId,
    required this.topicId,
  });

  @override
  State<TopicContentScreen> createState() => _TopicContentScreenState();
}

class _TopicContentScreenState extends State<TopicContentScreen> {
  // ---------------- DATA ----------------
  Topic? _topic;
  Content? _content;

  bool _loading = true;
  bool _generating = false;
  int _selectedIndex = 0;

  List<QuizQuestion>? _quizQuestions;
  List<int>? _selectedAnswers;
  bool _isLoadingQuiz = false;
  bool _quizSubmitted = false;

  // ---------------- CHAT ----------------
  bool _chatOpen = false;
  bool _chatLoading = false;

  final TextEditingController _chatController = TextEditingController();
  final List<_ChatMessage> _messages = [];

  // ---------------- LIFECYCLE ----------------
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // ---------------- API ----------------
  Future<void> _loadData() async {
    try {
      final topic = await client.topics.getTopicById(
        userId: widget.userId,
        topicId: widget.topicId,
      );
      final content = await client.content.getContent(
        userId: widget.userId,
        topicId: widget.topicId,
      );

      setState(() {
        _topic = topic;
        _content = content;
        _loading = false;
      });
    } catch (_) {
      _showError('Failed to load topic');
    }
  }

  Future<void> _generateContent() async {
    setState(() => _generating = true);

    try {
      final content = await client.content.generateContent(
        userId: widget.userId,
        topicId: widget.topicId,
      );

      setState(() {
        _content = content;
        _generating = false;
      });
    } catch (_) {
      setState(() => _generating = false);
      _showError('Content generation failed');
    }
  }

  // ---------------- CHAT ----------------
  Future<void> _sendMessage() async {
    final text = _chatController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text, true));
      _chatController.clear();
      _chatLoading = true;
    });

    try {
      final reply = await client.helperAi.askHelper(
        userId: widget.userId,
        topicName: _topic!.topic,
        topicDetails: _content?.body ?? '',
        question: text,
        conversationHistory: _messages.map((e) => e.text).toList(),
      );

      setState(() {
        _messages.add(_ChatMessage(reply, false));
        _chatLoading = false;
      });
    } catch (_) {
      setState(() => _chatLoading = false);
      _showError('AI failed to respond');
    }
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(_topic?.topic ?? 'Topic'),
            actions: [
              if (_selectedIndex == 0)
                Row(
                  children: [
                    const Text(
                      'Ask AI',
                      style: TextStyle(fontSize: 15, color: Colors.blue),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.smart_toy_outlined,
                        color: Colors.blue,
                        size: 35,
                      ),
                      onPressed: () {
                        setState(() => _chatOpen = !_chatOpen);
                      },
                    ),
                    const SizedBox(
                      width: 12,
                    )
                  ],
                ),
            ],
          ),
          body: _loading
              ? const Center(child: CircularProgressIndicator())
              : IndexedStack(
                  index: _selectedIndex,
                  children: [
                    _buildContentPage(),
                    _buildQuiz(),
                  ],
                ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (i) => setState(() => _selectedIndex = i),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.article_outlined),
                label: 'Content',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.quiz_outlined),
                label: 'Quiz',
              ),
            ],
          ),
        ),

        // CHAT PANEL
        _buildChatPanel(),
      ],
    );
  }

  Widget _buildContentPage() {
    if (_generating) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Generating content...'),
          ],
        ),
      );
    }

    if (_content == null) {
      return Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.auto_awesome),
          label: const Text('Generate Content'),
          onPressed: _generateContent,
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: SelectableText(_content!.body),
    );
  }

  Widget _buildQuiz() {
    if (_isLoadingQuiz) {
      return const Center(child: CircularProgressIndicator());
    }

    // Quiz not generated yet
    if (_quizQuestions == null || _selectedAnswers == null) {
      return Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.quiz),
          label: const Text('Generate Quiz'),
          onPressed: () async {
            setState(() {
              _isLoadingQuiz = true;
              _quizSubmitted = false;
            });

            try {
              final questions = await client.quiz.generateQuiz(
                userId: widget.userId,
                topicId: widget.topicId,
              );

              setState(() {
                _quizQuestions = questions;
                _selectedAnswers = List.filled(questions.length, -1);
                _isLoadingQuiz = false;
              });
            } catch (e) {
              setState(() => _isLoadingQuiz = false);
              _showError('Failed to generate quiz');
            }
          },
        ),
      );
    }

    // Quiz UI
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _quizQuestions!.length,
              itemBuilder: (_, index) {
                final q = _quizQuestions![index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Q${index + 1}. ${q.question}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...List.generate(q.options.length, (optIndex) {
                          final selected = _selectedAnswers![index] == optIndex;
                          final correct = q.correctIndex == optIndex;

                          Color? tileColor;
                          if (_quizSubmitted) {
                            if (correct) {
                              tileColor = Colors.green.withOpacity(0.2);
                            } else if (selected && !correct) {
                              tileColor = Colors.red.withOpacity(0.2);
                            }
                          }

                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: tileColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: RadioListTile<int>(
                              value: optIndex,
                              groupValue: _selectedAnswers![index],
                              onChanged: _quizSubmitted
                                  ? null
                                  : (v) {
                                      setState(() {
                                        _selectedAnswers![index] = v!;
                                      });
                                    },
                              title: Text(q.options[optIndex]),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Submit button
          ElevatedButton(
            onPressed: _quizSubmitted
                ? null
                : () async {
                    if (_selectedAnswers!.contains(-1)) {
                      _showError('Please answer all questions');
                      return;
                    }

                    try {
                      final success = await client.quiz.submitQuiz(
                        userId: widget.userId,
                        topicId: widget.topicId,
                        selectedIndexes: _selectedAnswers!,
                        questions: _quizQuestions!,
                      );

                      setState(() => _quizSubmitted = true);

                      _showError(
                        success
                            ? '🎉 All answers correct!'
                            : '❌ Some answers are incorrect',
                      );
                    } catch (e) {
                      _showError('Quiz submission failed');
                    }
                  },
            child: const Text('Submit Quiz'),
          ),
        ],
      ),
    );
  }

  // ---------------- CHAT PANEL ----------------
  Widget _buildChatPanel() {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      right: _chatOpen ? 0 : -320,
      top: 0,
      bottom: 0,
      width: 320,
      child: Material(
        elevation: 10,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Column(
              children: [
                // ================= HEADER =================
                Container(
                  color: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.smart_toy, color: Colors.white),
                      const SizedBox(width: 8),
                      const Text(
                        'Ask AI',
                        style: TextStyle(color: Colors.white),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () {
                          setState(() => _chatOpen = false);
                        },
                      ),
                    ],
                  ),
                ),

                // ================= MESSAGES =================
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    reverse: true, // keeps latest message visible
                    itemCount: _messages.length,
                    itemBuilder: (_, i) {
                      final msg = _messages[_messages.length - 1 - i];
                      return Align(
                        alignment: msg.isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: msg.isUser
                                ? Colors.blue.shade100
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(msg.text),
                        ),
                      );
                    },
                  ),
                ),

                // ================= INPUT =================
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _chatController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          decoration: const InputDecoration(
                            hintText: 'Ask about this topic...',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: _chatLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.send),
                        onPressed: _chatLoading ? null : _sendMessage,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}

// ---------------- CHAT MODEL ----------------
class _ChatMessage {
  final String text;
  final bool isUser;

  _ChatMessage(this.text, this.isUser);
}
