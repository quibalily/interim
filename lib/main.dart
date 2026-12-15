
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'router.dart';

void main() {
  runApp(const IlysApp());
}

class IlysApp extends StatelessWidget {
  const IlysApp({super.key});

  static const Color burgundy = Color(0xFF641E32);
  static const Color mutedRose = Color(0xFFD5B8B2);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "ily's",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: burgundy,
          primary: burgundy,
          surface: Colors.white,
        ),
        textTheme: GoogleFonts.latoTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(
            color: burgundy,
            fontWeight: FontWeight.w500,
          ),
          headlineLarge: GoogleFonts.playfairDisplay(
            color: burgundy,
            fontWeight: FontWeight.w500,
          ),
          headlineMedium: GoogleFonts.playfairDisplay(
            color: burgundy,
            fontWeight: FontWeight.w500,
          ),
          titleLarge: GoogleFonts.playfairDisplay(
            color: burgundy,
            fontWeight: FontWeight.w600,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: burgundy,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
