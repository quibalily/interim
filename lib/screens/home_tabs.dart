
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/sample_courses.dart';
import '../models/course.dart';

class HomeTabs extends StatefulWidget {
  final String userName;

  const HomeTabs({
    super.key,
    required this.userName,
  });

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int _selectedIndex = 0;

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    final pages = [
      const CoursesTab(),
      const SearchTab(),
      ProfileTab(userName: widget.userName),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: burgundy,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "ily's",
          style: GoogleFonts.cormorantGaramond(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: burgundy,
          ),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFF3E5E8),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// COURSES TAB

class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Container(
          height: 190,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: const DecorationImage(
              image: AssetImage('assets/images/bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: burgundy.withValues(alpha: 0.40),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'BEAUTY & SKINCARE ACADEMY',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'The Art of Beauty & Care.',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Learn, explore, and enhance your skills.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),

        Text(
          'Explore Our Courses',
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: burgundy,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'A collection of beauty and skincare lessons.',
          style: TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 20),

        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sampleCourses.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 22,
                mainAxisExtent: 260,
              ),
              itemBuilder: (context, index) {
                return CourseCard(
                  course: sampleCourses[index],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// COURSE CARD

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({
    super.key,
    required this.course,
  });

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        context.push('/courses/${course.id}');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: double.infinity,
              height: 160,
              color: const Color(0xFFF8F0F1),
              child: Image.asset(
                course.imagePath,
                width: double.infinity,
                height: 160,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: burgundy,
                      size: 30,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            course.code.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: burgundy,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            course.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.playfairDisplay(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: burgundy,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            '${course.duration} • ${course.level}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// SEARCH TAB

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
      children: [
        Text(
          'Discover',
          style: GoogleFonts.playfairDisplay(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            color: burgundy,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'Find a lesson to inspire your beauty journey.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 28),

        TextField(
          decoration: InputDecoration(
            hintText: 'Search courses...',
            hintStyle: const TextStyle(color: Colors.black45),
            prefixIcon: const Icon(
              Icons.search,
              color: burgundy,
            ),
            filled: true,
            fillColor: const Color(0xFFFAF6F6),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Color(0xFFD5B8B2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: burgundy,
                width: 1.5,
              ),
            ),
          ),
          onChanged: (value) {},
        ),

        const SizedBox(height: 24),

        const Text(
          'Explore all available lessons in the Courses tab.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black54,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

// PROFILE TAB

class ProfileTab extends StatelessWidget {
  final String userName;

  const ProfileTab({
    super.key,
    required this.userName,
  });

  static const Color burgundy = Color(0xFF641E32);

  Future<void> _signOut(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign Out'),
          content: const Text(
            'Are you sure you want to sign out?',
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
              style: ElevatedButton.styleFrom(
                backgroundColor: burgundy,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );

    if (result == true && context.mounted) {
      context.go('/signup');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 38,
                horizontal: 20,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF6F6),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFFD5B8B2),
                ),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 42,
                    backgroundColor: Color(0xFFF3E5E8),
                    child: Icon(
                      Icons.person_outline,
                      size: 44,
                      color: burgundy,
                    ),
                  ),

                  const SizedBox(height: 22),

                  Text(
                    'Welcome!',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: burgundy,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 28),

                  SizedBox(
                    width: 180,
                    height: 46,
                    child: OutlinedButton(
                      onPressed: () => _signOut(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: burgundy,
                        side: const BorderSide(color: burgundy),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'SIGN OUT',
                        style: TextStyle(
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
