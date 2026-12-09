import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1E5BFF);
    const darkText = Color(0xFF111827);

    return MaterialApp(
      title: 'LocalBiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          primary: primaryBlue,
          surface: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: darkText),
          bodyMedium: TextStyle(color: darkText),
          titleLarge: TextStyle(color: darkText, fontWeight: FontWeight.w600),
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: Text('LocalBiz setup OK'),
        ),
      ),
    );
  }
}
