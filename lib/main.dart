import 'package:material_ui/material_ui.dart';
import 'screens/home_shell.dart';
import 'screens/journal_detail_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'theme/internly_theme.dart';

void main() {
  runApp(const InternlyApp());
}

class InternlyApp extends StatelessWidget {
  const InternlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Internly - Document Your Journey',
      debugShowCheckedModeBanner: false,
      theme: InternlyTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LandingScreen(),
        '/register': (context) => const RegisterScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeShell(),
        '/journal-detail': (context) => const JournalDetailScreen(),
      },
    );
  }
}
