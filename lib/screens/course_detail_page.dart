
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../data/sample_courses.dart';
import '../models/course.dart';

class CourseDetailPage extends StatelessWidget {
  final String courseId;

  const CourseDetailPage({
    super.key,
    required this.courseId,
  });

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    Course? course;

    for (final item in sampleCourses) {
      if (item.id == courseId) {
        course = item;
        break;
      }
    }

    if (course == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Course Details'),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.search_off,
                size: 55,
                color: burgundy,
              ),
              const SizedBox(height: 12),
              const Text('Course not found'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Back to Courses'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
        foregroundColor: burgundy,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: double.infinity,
                height: 220,
                color: const Color(0xFFF8F0F1),
                child: Image.asset(
                  course.imagePath,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported_outlined,
                      size: 50,
                      color: burgundy,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              course.code,
              style: const TextStyle(
                color: burgundy,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              course.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: burgundy,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              course.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                const Icon(Icons.schedule, color: burgundy),
                const SizedBox(width: 8),
                Text(course.duration),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.bar_chart, color: burgundy),
                const SizedBox(width: 8),
                Text(course.level),
              ],
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: burgundy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () async {
                  final result = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) {
                      return AlertDialog(
                        title: const Text('Enroll in Course'),
                        content: Text(
                          'Would you like to enroll in ${course!.title}?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(dialogContext, false);
                            },
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(dialogContext, true);
                            },
                            child: const Text('Enroll'),
                          ),
                        ],
                      );
                    },
                  );

                  if (result == true && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Enrolled in ${course!.code}.'),
                      ),
                    );
                  }
                },
                child: const Text('Enroll Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
