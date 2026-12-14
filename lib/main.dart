
import 'package:material_ui/material_ui.dart';
import 'router.dart';

void main() {
  runApp(const IlysApp());
}

class IlysApp extends StatelessWidget {
  const IlysApp({super.key});

  static const Color burgundy = Color(0xFF641E32);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "ily's",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: burgundy,
          surface: Colors.white,
        ),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
