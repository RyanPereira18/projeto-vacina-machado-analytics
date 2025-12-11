class SetorModel {
  final int cdSetor;
  final int popTotal;
  final int popRisco;

  SetorModel({
    required this.cdSetor,
    required this.popTotal,
    required this.popRisco,
  });

  factory SetorModel.fromJson(Map<String, dynamic> json) {
    return SetorModel(
      cdSetor: json['CD_SETOR'],
      popTotal: json['Pop_Total'],
      popRisco: json['D_Pop_Risco'],
    );
  }

  String get status {
    if (popRisco > 600) return 'critical';
    if (popRisco > 400) return 'warning';
    return 'safe';
  }

  String get statusLabel {
    switch (status) {
      case 'critical': return 'Alta Prioridade';
      case 'warning': return 'Atenção';
      case 'safe': return 'Monitoramento';
      default: return '-';
    }
  }

  String get codigoVisual {
    String codigoFull = cdSetor.toString();
    if (codigoFull.length > 3) {
      return "...${codigoFull.substring(codigoFull.length - 3)}";
    }
    return codigoFull;
  }
}