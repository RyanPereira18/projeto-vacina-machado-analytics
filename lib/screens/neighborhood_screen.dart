import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';
// REMOVIDO: import 'package:intl/intl.dart'; (Não é mais necessário)
import '../models/setor_model.dart';

class NeighborhoodScreen extends StatefulWidget {
  const NeighborhoodScreen({super.key});

  @override
  State<NeighborhoodScreen> createState() => _NeighborhoodScreenState();
}

class _NeighborhoodScreenState extends State<NeighborhoodScreen> {
  List<SetorModel> setores = [];
  Map<String, dynamic>? dadosVacinacao;
  
  // Variáveis para o Gráfico de Linha (Temporal)
  List<FlSpot> pontosGraficoLinha = [];
  List<String> labelsMeses = [];
  double maxNotificacoes = 0;

  bool isLoading = true;
  int _selectedIndex = 0;
  SetorModel? selectedSetor;
  
  // Estado do Filtro
  String _filtroAtual = 'Todos'; 

  @override
  void initState() {
    super.initState();
    loadAllData();
  }

  Future<void> loadAllData() async {
    try {
      final String setoresRaw = await rootBundle.loadString('assets/data/Coleta 3_D_Populacao_Setores_Machado_Limpo.json');
      final List<dynamic> setoresList = json.decode(setoresRaw);
      
      final String vacinaRaw = await rootBundle.loadString('assets/data/Coleta 2_C_Vacinal_Consolidado_Machado_Limpo.json');
      final List<dynamic> vacinaList = json.decode(vacinaRaw);

      final String sivepRaw = await rootBundle.loadString('assets/data/Coleta 1_I_SIVEP_Gripe_Machado_Limpo.json');
      final List<dynamic> sivepList = json.decode(sivepRaw);

      _processarDadosTemporais(sivepList);

      setState(() {
        setores = setoresList.map((j) => SetorModel.fromJson(j)).toList();
        setores.sort((a, b) => b.popRisco.compareTo(a.popRisco));
        
        if (vacinaList.isNotEmpty) {
          dadosVacinacao = vacinaList.first;
        }
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Erro: $e");
      setState(() => isLoading = false);
    }
  }

  void _processarDadosTemporais(List<dynamic> lista) {
    Map<String, int> contagemPorMes = {};
    for (var item in lista) {
      if (item['DT_NOTIFIC'] != null) {
        try {
          DateTime data = DateTime.parse(item['DT_NOTIFIC']);
          String chaveMes = "${data.year}-${data.month.toString().padLeft(2, '0')}";
          contagemPorMes[chaveMes] = (contagemPorMes[chaveMes] ?? 0) + 1;
        } catch (_) {}
      }
    }
    var chaves = contagemPorMes.keys.toList()..sort();
    
    pontosGraficoLinha = [];
    labelsMeses = [];
    maxNotificacoes = 0;

    for (int i = 0; i < chaves.length; i++) {
      double qtd = contagemPorMes[chaves[i]]!.toDouble();
      pontosGraficoLinha.add(FlSpot(i.toDouble(), qtd));
      labelsMeses.add(chaves[i]);
      if (qtd > maxNotificacoes) maxNotificacoes = qtd;
    }
  }

  // Lógica de Filtro
  List<SetorModel> get setoresFiltrados {
    if (_filtroAtual == 'Todos') return setores;
    if (_filtroAtual == 'Crítico') return setores.where((s) => s.status == 'critical').toList();
    if (_filtroAtual == 'Atenção') return setores.where((s) => s.status == 'warning').toList();
    if (_filtroAtual == 'Estável') return setores.where((s) => s.status == 'safe').toList();
    return setores;
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'critical': return Colors.red;
      case 'warning': return Colors.orange;
      case 'safe': return Colors.green;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? "Mapeamento de Risco" : "Painel Epidemiológico"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      endDrawer: _buildSetorDetailsDrawer(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : _selectedIndex == 0
              ? _buildSetoresGrid()
              : _buildAnaliseView(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        onTap: (idx) => setState(() => _selectedIndex = idx),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Mapa de Setores"),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: "Dados Gerais"),
        ],
      ),
    );
  }

  Widget _buildSetoresGrid() {
    final listaExibida = setoresFiltrados;

    return Column(
      children: [
        // --- BARRA DE FILTROS ---
        Container(
          color: Colors.blueAccent,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('Todos', Colors.white, Colors.blue),
                const SizedBox(width: 8),
                _buildFilterChip('Crítico', Colors.red, Colors.white),
                const SizedBox(width: 8),
                _buildFilterChip('Atenção', Colors.orange, Colors.white),
                const SizedBox(width: 8),
                _buildFilterChip('Estável', Colors.green, Colors.white),
              ],
            ),
          ),
        ),
        
        // --- CONTAGEM DE RESULTADOS ---
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text(
            "${listaExibida.length} setores encontrados",
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ),

        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8,
            ),
            itemCount: listaExibida.length,
            itemBuilder: (context, index) {
              final setor = listaExibida[index];
              final color = getStatusColor(setor.status);

              return GestureDetector(
                onTap: () {
                  setState(() => selectedSetor = setor);
                  Scaffold.of(context).openEndDrawer();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 4, offset: const Offset(0, 2))
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "COD ${setor.codigoVisual}",
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "${setor.popRisco}",
                        style: TextStyle(
                          fontSize: 22, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.grey[800]
                        ),
                      ),
                      const Text("Vulneráveis", style: TextStyle(fontSize: 9, color: Colors.grey)),
                      const Spacer(),
                      Container(
                        height: 6,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, Color color, Color textColor) {
    final bool isSelected = _filtroAtual == label;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() => _filtroAtual = label);
      },
      backgroundColor: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.2),
      selectedColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.blueAccent : Colors.white,
        fontWeight: FontWeight.bold,
      ),
      checkmarkColor: Colors.blueAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Colors.transparent)),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
    );
  }

  Widget _buildAnaliseView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Card de Vacinação
          if (dadosVacinacao != null) ...[
            _buildChartCard(
              "Cobertura Vacinal", 
              "Comparativo Anual", 
              BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 1.0,
                  barGroups: [
                    _makeBarGroup(0, dadosVacinacao!['C_Vacinal_2023'] ?? 0.0, Colors.grey),
                    _makeBarGroup(1, dadosVacinacao!['C_Vacinal_2024'] ?? 0.0, Colors.blueAccent),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30, getTitlesWidget: (val, _) => Text("${(val*100).toInt()}%", style: const TextStyle(fontSize: 10)))),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (val, _) => Text(val == 0 ? "2023" : "2024", style: const TextStyle(fontWeight: FontWeight.bold)))),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                ),
              )
            ),
          ],
          const SizedBox(height: 20),
          // Card de Notificações
          _buildChartCard(
            "Série Histórica de Notificações", 
            "Evolução Mensal (SIVEP)", 
            pontosGraficoLinha.isEmpty 
              ? const Center(child: Text("Carregando..."))
              : LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: pontosGraficoLinha,
                        isCurved: true,
                        color: Colors.redAccent,
                        barWidth: 3,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(show: true, color: Colors.red.withValues(alpha: 0.1)),
                      ),
                    ],
                    titlesData: const FlTitlesData(
                      // CORREÇÃO DOS AVISOS 'prefer_const_constructors':
                      bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)), 
                      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30)),
                      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: true, drawVerticalLine: false),
                    borderData: FlBorderData(show: false),
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard(String title, String subtitle, Widget chart) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 20),
          Expanded(child: chart),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, Color color) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: color, width: 25, borderRadius: BorderRadius.circular(4))
    ]);
  }

  Widget _buildSetorDetailsDrawer() {
    if (selectedSetor == null) return const Drawer();
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: getStatusColor(selectedSetor!.status)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Análise de Setor", style: TextStyle(color: Colors.white, fontSize: 12)),
                Text("Cód: ${selectedSetor!.cdSetor}", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("População Total"),
            trailing: Text("${selectedSetor!.popTotal}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.warning, color: Colors.red),
            title: const Text("População de Risco"),
            subtitle: const Text("Prioridade de Vacinação"),
            trailing: Text("${selectedSetor!.popRisco}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
          ),
        ],
      ),
    );
  }
}