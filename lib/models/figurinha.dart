class Figurinha {
  final String pais;
  final String codigo;
  final int numero;
  final String nome;
  final String tipo;
  final bool tenho;
  final int repetidas;

  const Figurinha({
    required this.pais,
    required this.codigo,
    required this.numero,
    required this.nome,
    required this.tipo,
    required this.tenho,
    required this.repetidas,
  });

  Map<String, dynamic> toMap() {
    return {
      'pais': pais,
      'codigo': codigo,
      'numero': numero,
      'nome': nome,
      'tipo': tipo,
      'tenho': tenho,
      'repetidas': repetidas,
    };
  }

  factory Figurinha.fromMap(Map map) {
    return Figurinha(
      pais: map['pais'] ?? '',
      codigo: map['codigo'] ?? '',
      numero: map['numero'] ?? 0,
      nome: map['nome'] ?? '',
      tipo: map['tipo'] ?? '',
      tenho: map['tenho'] ?? false,
      repetidas: map['repetidas'] ?? 0,
    );
  }

  Figurinha copyWith({
    String? pais,
    String? codigo,
    int? numero,
    String? nome,
    String? tipo,
    bool? tenho,
    int? repetidas,
  }) {
    return Figurinha(
      pais: pais ?? this.pais,
      codigo: codigo ?? this.codigo,
      numero: numero ?? this.numero,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      tenho: tenho ?? this.tenho,
      repetidas: repetidas ?? this.repetidas,
    );
  }
}
