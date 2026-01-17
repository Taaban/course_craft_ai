import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:course_craft_ai_flutter/features/course/screens/create_course_screen.dart';
import 'package:course_craft_ai_flutter/features/profile/screens/add_details_screen.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';
import '../widgets/course_list.dart';
import '../widgets/delete_course_dialog.dart';
import '../widgets/exam_list.dart';
import '../widgets/welcome_section.dart';

class HomeScreen extends StatefulWidget {
  final int userId;
  const HomeScreen({super.key, required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Profile? profile;
  List<Course> courses = [];

  bool profileLoading = true;
  bool coursesLoading = true;

  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadCourses();
  }

  Future<void> _loadProfile() async {
    try {
      final fetchedProfile = await client.profile.getProfile(widget.userId);
      setState(() {
        profile = fetchedProfile;
        profileLoading = false;
      });
    } catch (e) {
      profileLoading = false;
      _showError('Error loading profile: $e');
    }
  }

  Future<void> _loadCourses() async {
    setState(() {
      coursesLoading = true;
    });
    try {
      final fetchedCourses = await client.course.getUserCourses(userId: widget.userId);

      bool coursesUpdated = false;
      for (final course in fetchedCourses) {
        if (course.status != 'completed') {
          final topics = await client.topics.getCourseTopics(userId: widget.userId, courseId: course.id!);
          if (topics.isNotEmpty &&
              topics.every((topic) => topic.status == 'completed')) {
            if (course.examCount == 0) {
              await client.course.updateCourseStatus(
                  userId: widget.userId, courseId: course.id!, status: 'completed');
              coursesUpdated = true;
            } else {
              final exams =
                  await client.examList.getExamsByCourse(userId: widget.userId, courseId: course.id!);
              if (exams.isNotEmpty &&
                  exams.every((exam) => exam.status.toLowerCase() == 'passed')) {
                await client.course.updateCourseStatus(
                    userId: widget.userId, courseId: course.id!, status: 'completed');
                coursesUpdated = true;
              }
            }
          }
        }
      }

      if (coursesUpdated) {
        final refetchedCourses =
            await client.course.getUserCourses(userId: widget.userId);
        setState(() {
          courses = refetchedCourses;
          coursesLoading = false;
        });
      } else {
        setState(() {
          courses = fetchedCourses;
          coursesLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        coursesLoading = false;
      });
      _showError('Error loading courses: $e');
    }
  }

  Future<void> _deleteCourse(int courseId) async {
    final originalCourses = List<Course>.from(courses);

    setState(() {
      courses.removeWhere((course) => course.id == courseId);
    });

    try {
      await client.course.deleteCourse(userId: widget.userId, courseId: courseId);
    } catch (e) {
      _showError('Error deleting course: $e');
      setState(() {
        courses = originalCourses;
      });
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onCreateCourseTap() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CreateCourseScreen(userId: widget.userId),
      ),
    );
    _loadCourses();
  }

  Widget _buildExamsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            'Exam List',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ExamsList(
            userId: widget.userId,
            courses: courses,
            loading: coursesLoading,
            onReload: _loadCourses,
          ),
        ),
      ],
    );
  }


  Widget _buildCoursesTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            'Course List',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: CoursesList(
            userId: widget.userId,
            courses: courses,
            loading: coursesLoading,
            onReload: _loadCourses,
            onDeleteCourse: _showDeleteConfirmationDialog,
          ),
        ),
      ],
    );
  }



  void _showDeleteConfirmationDialog(int courseId) async {
    final confirmed = await showDeleteConfirmationDialog(
      context: context,
    );

    if (confirmed == true) {
      _deleteCourse(courseId);
    }
  }


  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
      _buildExamsTab(),
      _buildCoursesTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Exams' : 'Courses'),
        elevation: 2,
        shadowColor: Colors.grey,
      ),

      body: Column(
        children: [
          WelcomeSection(
            profile: profile,
            loading: profileLoading,
            onEdit: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddDetailsScreen(
                    userId: widget.userId,
                    profile: profile,
                  ),
                ),
              );
              _loadProfile();
            },
          ),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: widgetOptions,
            ),
          ),
        ],
      ),



      floatingActionButton: FloatingActionButton(
        onPressed: _onCreateCourseTap,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  Icons.menu_book,
                  color: _selectedIndex == 1 ? Colors.blue : Colors.grey,
                ),
                onPressed: () => _onNavTap(1),
              ),
              const SizedBox(width: 40),
              IconButton(
                icon: Icon(
                  Icons.assignment,
                  color: _selectedIndex == 0 ? Colors.blue : Colors.grey,
                ),
                onPressed: () => _onNavTap(0),
              ),
            ],
          ),
        ),
      ),
    );

  }
}
