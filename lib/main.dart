import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/neighborhood_screen.dart';

void main() {
  runApp(const VacinaMachadoApp());
}

class VacinaMachadoApp extends StatelessWidget {
  const VacinaMachadoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vacina Machado',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
        // Define a fonte padrão como Roboto (opcional)
        fontFamily: 'Roboto', 
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/home': (context) => const HomeScreen(),
        '/bairros': (context) => const NeighborhoodScreen(),
      },
    );
  }
}