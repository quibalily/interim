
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
        title: Text(
          "ily's",
          style: GoogleFonts.cormorantGaramond(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: burgundy,
          ),
        ),
        centerTitle: true,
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
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        // HEADER BACKGROUND IMAGE
        Container(
          height: 210,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            image: const DecorationImage(
              image: AssetImage('assets/images/bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: burgundy.withValues(alpha: 0.40),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'BEAUTY & SKINCARE ACADEMY',
                  style: GoogleFonts.lato(
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Discover Your Beauty',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Learn, explore, and enhance your skills.',
                  style: GoogleFonts.lato(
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
          'Explore our courses',
          style: GoogleFonts.playfairDisplay(
            fontSize: 27,
            fontWeight: FontWeight.bold,
            color: burgundy,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'Choose a lesson and discover something new.',
          style: GoogleFonts.lato(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 20),

        ...sampleCourses.map(
          (course) => CourseCard(course: course),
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
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: Color(0xFFD5B8B2),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/courses/${course.id}');
        },
        child: Row(
          children: [
            Image.asset(
              course.imagePath,
              height: 125,
              width: 115,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 125,
                  width: 115,
                  color: const Color(0xFFF8F0F1),
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: burgundy,
                    size: 30,
                  ),
                );
              },
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.code,
                      style: const TextStyle(
                        color: burgundy,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      course.title,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: burgundy,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${course.duration} • ${course.level}',
                      style: GoogleFonts.lato(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.arrow_forward_ios,
                color: burgundy,
                size: 15,
              ),
            ),
          ],
        ),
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
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Find your next lesson',
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: burgundy,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Explore the available beauty and skincare courses.',
          style: TextStyle(color: Colors.black54),
        ),

        const SizedBox(height: 24),

        TextField(
          decoration: InputDecoration(
            hintText: 'Search courses...',
            prefixIcon: const Icon(
              Icons.search,
              color: burgundy,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onChanged: (value) {},
        ),

        const SizedBox(height: 20),

        const Center(
          child: Text(
            'Browse all courses in the Courses tab.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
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
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFF3E5E8),
              child: Icon(
                Icons.person,
                size: 48,
                color: burgundy,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Welcome!',
              style: GoogleFonts.playfairDisplay(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: burgundy,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              userName,
              style: GoogleFonts.lato(
                fontSize: 17,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: 180,
              height: 48,
              child: OutlinedButton(
                onPressed: () => _signOut(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: burgundy,
                  side: const BorderSide(color: burgundy),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('SIGN OUT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
