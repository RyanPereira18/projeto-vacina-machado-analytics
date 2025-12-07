import 'package:flutter/material.dart';

class RegiaoData {
  final String nome;
  final double score;
  final double cobertura;
  final int casos;
  final int densidade;
  final int vulnSocial;

  RegiaoData({
    required this.nome,
    required this.score,
    required this.cobertura,
    required this.casos,
    required this.densidade,
    required this.vulnSocial,
  });

  factory RegiaoData.fromJson(Map<String, dynamic> json) {
    return RegiaoData(
      nome: json['regiao_bairro'] ?? 'Desconhecido',
      score: (json['SCORE_PRIORIDADE'] ?? 0).toDouble(),
      cobertura: (json['taxa_cobertura'] ?? 0).toDouble(),
      casos: (json['casos_confirmados'] ?? 0).toInt(),
      densidade: (json['densidade_pop'] ?? 0).toInt(),
      vulnSocial: (json['vuln_social'] ?? 0).toInt(),
    );
  }

  Color get corPrioridade {
    if (score >= 0.6) return Colors.redAccent;
    if (score >= 0.3) return Colors.orangeAccent;
    return Colors.green;
  }
}