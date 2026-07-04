import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/create_announcement_screen.dart';
import 'screens/market_pulse_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ProduitApp());
}

class ProduitApp extends StatelessWidget {
  const ProduitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produit App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const MainScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/chat': (context) => const ChatScreen(
              contactName: 'Jean-Baptiste',
              contactInitials: 'JB',
              avatarColor: Color(0xFF6C63FF),
            ),
        '/messages': (context) => const MessagesListScreen(),
        '/create': (context) => const CreateAnnouncementScreen(),
        '/market': (context) => const MarketPulseScreen(),
      },
    );
  }
}
