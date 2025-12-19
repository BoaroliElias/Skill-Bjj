class Treino {
  final int? id;
  final DateTime data;
  final int duracaoMinutos;
  final String tipo;
  final List<String> tecnicas;
  final String? anotacoes;
  final bool sincronizado;
  final DateTime? dataCriacao;
  final DateTime? dataAtualizacao;

  Treino({
    this.id,
    required this.data,
    required this.duracaoMinutos,
    required this.tipo,
    required this.tecnicas,
    this.anotacoes,
    this.sincronizado = false,
    this.dataCriacao,
    this.dataAtualizacao,
  });

  factory Treino.fromJson(Map<String, dynamic> json) {
    return Treino(
      id: json['id'],
      data: DateTime.parse(json['data']),
      duracaoMinutos: json['duracaoMinutos'],
      tipo: json['tipo'],
      tecnicas: List<String>.from(json['tecnicas'] ?? []),
      anotacoes: json['anotacoes'],
      sincronizado: json['sincronizado'] ?? true,
      dataCriacao: json['dataCriacao'] != null 
          ? DateTime.parse(json['dataCriacao']) 
          : null,
      dataAtualizacao: json['dataAtualizacao'] != null 
          ? DateTime.parse(json['dataAtualizacao']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'data': data.toIso8601String(),
      'duracaoMinutos': duracaoMinutos,
      'tipo': tipo,
      'tecnicas': tecnicas,
      'anotacoes': anotacoes,
    };
  }

  Treino copyWith({
    int? id,
    DateTime? data,
    int? duracaoMinutos,
    String? tipo,
    List<String>? tecnicas,
    String? anotacoes,
    bool? sincronizado,
    DateTime? dataCriacao,
    DateTime? dataAtualizacao,
  }) {
    return Treino(
      id: id ?? this.id,
      data: data ?? this.data,
      duracaoMinutos: duracaoMinutos ?? this.duracaoMinutos,
      tipo: tipo ?? this.tipo,
      tecnicas: tecnicas ?? this.tecnicas,
      anotacoes: anotacoes ?? this.anotacoes,
      sincronizado: sincronizado ?? this.sincronizado,
      dataCriacao: dataCriacao ?? this.dataCriacao,
      dataAtualizacao: dataAtualizacao ?? this.dataAtualizacao,
    );
  }
}

