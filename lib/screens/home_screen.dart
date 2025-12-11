import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedState;
  String? selectedCity;
  bool showCityDropdown = false;

  final Map<String, List<String>> locations = {
    'Minas Gerais': ['Machado', 'Alfenas', 'Poços de Caldas'],
    'São Paulo': ['Campinas', 'São Paulo'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Portal Vacina Machado",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage('assets/images/Brazil_Map.png'),
            fit: BoxFit.contain,
            opacity: 0.10,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 1),
              
              _buildSelectionCard(
                label: "Selecione o Estado",
                icon: Icons.map_outlined,
                value: selectedState,
                items: locations.keys.toList(),
                onChanged: (val) {
                  setState(() {
                    selectedState = val;
                    selectedCity = null;
                    showCityDropdown = true;
                  });
                },
              ),

              const SizedBox(height: 20),

              AnimatedOpacity(
                opacity: showCityDropdown ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                child: IgnorePointer(
                  ignoring: !showCityDropdown,
                  child: _buildSelectionCard(
                    label: "Selecione a Cidade",
                    icon: Icons.location_city,
                    value: selectedCity,
                    items: locations[selectedState] ?? [],
                    onChanged: (val) {
                      setState(() => selectedCity = val);
                      if (val == 'Machado') {
                        _navigateToDashboard();
                      }
                    },
                  ),
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToDashboard() {
    // Feedback visual
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Acessando dados de vigilância..."),
        duration: Duration(milliseconds: 800),
        backgroundColor: Colors.blueAccent,
      ),
    );

    // Navegação segura com verificação de montagem
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return; // <--- CORREÇÃO DO WARNING AQUI
      Navigator.pushNamed(context, '/bairros');
    });
  }

  Widget _buildSelectionCard({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
        border: Border.all(color: Colors.blueAccent.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blueAccent, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                hint: Text(label, style: TextStyle(color: Colors.grey[600])),
                value: value,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.blueAccent),
                style: const TextStyle(
                  color: Colors.black87, 
                  fontSize: 16, 
                  fontWeight: FontWeight.w500
                ),
                borderRadius: BorderRadius.circular(16),
                items: items.map((String val) {
                  return DropdownMenuItem(value: val, child: Text(val));
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}