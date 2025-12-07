import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Importação das telas (Screens)
import 'screens/welcome_screen.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const VacinaMachadoApp());
}

class VacinaMachadoApp extends StatelessWidget {
  const VacinaMachadoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prioridade Vacinal Machado',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: GoogleFonts.latoTextTheme(),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      // Rota inicial
      initialRoute: '/',
      // Mapa de Rotas (Navegação)
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/dashboard': (context) => const DashboardScreen(),
      },
    );
  }
}