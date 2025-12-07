import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:fl_chart/fl_chart.dart';
// Importação do modelo que criamos
import '../models/regiao_data.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<RegiaoData> regioes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    try {
      final String response = await rootBundle.loadString('assets/dados_prioridade.json');
      final List<dynamic> data = json.decode(response);
      
      setState(() {
        regioes = data.map((json) => RegiaoData.fromJson(json)).toList();
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Erro ao carregar dados: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final top5Regioes = regioes.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel de Prioridade', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Top 5 - Regiões Críticas", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  Container(
                    height: 220,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 10)],
                    ),
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 1.0,
                        barGroups: top5Regioes.asMap().entries.map((entry) {
                          final index = entry.key;
                          final regiao = entry.value;
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: regiao.score,
                                color: regiao.corPrioridade,
                                width: 16,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          );
                        }).toList(),
                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                if (value.toInt() >= top5Regioes.length) return const Text('');
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    top5Regioes[value.toInt()].nome.substring(0, 3).toUpperCase(),
                                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        gridData: const FlGridData(show: false),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Text("Detalhamento por Região", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: regioes.length,
                    itemBuilder: (context, index) {
                      final regiao = regioes[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: regiao.corPrioridade,
                                    child: Text(
                                      (index + 1).toString(),
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(regiao.nome, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                        Text(
                                          "Score de Risco: ${regiao.score.toStringAsFixed(2)}",
                                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      const Text("Cobertura", style: TextStyle(fontSize: 10, color: Colors.grey)),
                                      Text(
                                        "${regiao.cobertura}%",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: regiao.cobertura < 70 ? Colors.red : Colors.green,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              const Divider(),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  _gerarExplicacao(regiao),
                                  style: TextStyle(fontSize: 12, color: Colors.grey[800], fontStyle: FontStyle.italic),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }

  String _gerarExplicacao(RegiaoData r) {
    if (r.cobertura < 60 && r.casos > 50) {
      return "🚨 CRÍTICO: Baixa vacinação gerou surto ativo. Prioridade máxima.";
    } else if (r.densidade > 3000) {
      return "⚠️ ATENÇÃO: Alta densidade populacional. Risco de propagação.";
    } else if (r.vulnSocial >= 4) {
      return "ℹ️ AÇÃO SOCIAL: Região vulnerável. Necessário busca ativa.";
    } else if (r.cobertura < 80) {
      return "⚠️ ALERTA: Cobertura vacinal abaixo da meta ideal (90%).";
    }
    return "✅ MONITORAR: Situação controlada.";
  }
}