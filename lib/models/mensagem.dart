
class Mensagem {
  final String nome;
  final String texto;
  final String data;

  const Mensagem({
    required this.nome,
    required this.texto,
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': nome,
      'message': texto,
      'date': data,
    };
  }

  factory Mensagem.fromMap(Map<String, dynamic> map) {
    return Mensagem(
      nome: map['name'] as String? ?? 'Aluno',
      texto: map['message'] as String? ?? '',
      data: map['date'] as String? ?? '',
    );
  }
}
