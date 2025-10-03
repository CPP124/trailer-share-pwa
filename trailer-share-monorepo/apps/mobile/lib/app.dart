import 'package:flutter/material.dart';
import 'features/ar/ar_view.dart';
import 'features/booking/booking_screen.dart';
import 'features/auth/login_screen.dart';

class TrailerApp extends StatelessWidget {
  const TrailerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trailer Share',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/booking': (context) => const BookingScreen(),
        '/ar': (context) => const ARViewScreen(),
      },
    );
  }
}
