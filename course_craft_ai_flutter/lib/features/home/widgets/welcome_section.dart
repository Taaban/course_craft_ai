import 'package:flutter/material.dart';
import 'package:course_craft_ai_client/course_craft_ai_client.dart';

class WelcomeSection extends StatelessWidget {
  final Profile? profile;
  final bool loading;
  final VoidCallback onEdit;

  const WelcomeSection({
    super.key,
    required this.profile,
    required this.loading,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const LinearProgressIndicator(minHeight: 2);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xfff5f5f5) ,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black26,blurRadius: 5)]
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile != null
                        ? 'Welcome, ${profile!.fullName}'
                        : 'Welcome',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    profile?.bio ?? 'Your personal learning assistant',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: onEdit,
            )
          ],
        ),
      ),
    );
  }
}
