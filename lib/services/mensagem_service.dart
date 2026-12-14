
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mensagem.dart';

class MensagemService {
  static const String _storageKey = 'mensagens_marcela_v1';

  Future<List<Mensagem>> carregarMensagens() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);

    if (raw == null) return [];

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;

      return decoded.map((item) {
        return Mensagem.fromMap(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> salvarMensagens(List<Mensagem> mensagens) async {
    final prefs = await SharedPreferences.getInstance();

    final dados = mensagens.map((mensagem) {
      return mensagem.toMap();
    }).toList();

    await prefs.setString(_storageKey, jsonEncode(dados));
  }
}
