import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // Fundo escuro moderno
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: size.height * 0.05),

              const Text(
                "SISTEMA DE VIGILÂNCIA",
                style: TextStyle(
                  color: Colors.white54,
                  letterSpacing: 3,
                  fontSize: 12,
                  fontWeight: FontWeight.w600
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "VACINA MACHADO",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Colors.blueAccent, blurRadius: 25)],
                ),
              ),
              
              SizedBox(height: size.height * 0.05),

              // --- CORREÇÃO DA LOGO AQUI ---
              Expanded(
                flex: 3,
                child: Center(
                  child: Container(
                    width: size.width * 0.6, // Tamanho controlado
                    height: size.width * 0.6,
                    padding: const EdgeInsets.all(25), // Espaço interno (padding)
                    decoration: BoxDecoration(
                      color: Colors.white, // Fundo BRANCO para mascarar o JPG/PNG
                      shape: BoxShape.circle, // Formato circular
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withValues(alpha: 0.3),
                          blurRadius: 30,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/vacina-logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              // -----------------------------

              SizedBox(height: size.height * 0.05),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 4,
                  shadowColor: Colors.blueAccent.withValues(alpha: 0.5),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("ACESSAR DADOS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ),
              ),
              
              SizedBox(height: size.height * 0.05),
              
              const Text(
                "Versão 1.0.0 • Dados SIVEP & IBGE",
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}