import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';

class AddDetailsScreen extends StatefulWidget {
  final int userId;
  final Profile? profile;
  const AddDetailsScreen({super.key, required this.userId, this.profile});

  @override
  State<AddDetailsScreen> createState() => _AddDetailsScreenState();
}

class _AddDetailsScreenState extends State<AddDetailsScreen> {
  final nameController = TextEditingController();
  final bioController = TextEditingController();
  final geminiApiKeyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.profile != null) {
      nameController.text = widget.profile!.fullName;
      bioController.text = widget.profile!.bio!;
      geminiApiKeyController.text = widget.profile!.geminiApiKey;
    }
  }

  void _saveProfile() async {
    try {
      await client.profile.createProfile(
        userId: widget.userId,
        fullName: nameController.text.trim(),
        bio: bioController.text.trim(),
        geminiApiKey: geminiApiKeyController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.profile != null ? 'Edit Details' : 'Add Details',
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // App Title
            const Center(
              child: Text(
                'Teacher AI',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Subtitle
            Center(
              child: Text(
                widget.profile != null
                    ? 'Edit your name and bio.'
                    : 'Enter your name, bio and Gemini API key to get started.\n\n'
                    'You can find your API key from Google AI Studio.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Name Field
            TextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Bio Field
            TextField(
              controller: bioController,
              maxLines: 3,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Bio',
                prefixIcon: Icon(Icons.info_outline),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // API Key Field
            TextField(
              controller: geminiApiKeyController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Gemini API Key',
                prefixIcon: Icon(Icons.key),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 32),

            // Save Button
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

}
