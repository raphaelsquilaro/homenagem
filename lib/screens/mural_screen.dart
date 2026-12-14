
import 'package:flutter/material.dart';
import '../main.dart';
import '../models/mensagem.dart';
import '../services/mensagem_service.dart';

class MuralScreen extends StatefulWidget {
  const MuralScreen({super.key});

  @override
  State<MuralScreen> createState() => _MuralScreenState();
}

class _MuralScreenState extends State<MuralScreen> {
  final _nameController = TextEditingController();
  final _messageController = TextEditingController();
  final _mensagemService = MensagemService();

  List<Mensagem> _messages = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    try {
      final messages = await _mensagemService.carregarMensagens();

      if (!mounted) return;

      setState(() {
        _messages = messages;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _messages = [];
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível carregar as mensagens.'),
        ),
      );
    }
  }

  Future<void> _saveMessage() async {
    final name = _nameController.text.trim();
    final message = _messageController.text.trim();

    if (name.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha seu nome e sua mensagem.'),
        ),
      );
      return;
    }

    final entry = Mensagem(
      nome: name,
      texto: message,
      data: DateTime.now().toIso8601String(),
    );

    final updated = [entry, ..._messages];

    try {
      await _mensagemService.salvarMensagens(updated);

      if (!mounted) return;

      setState(() {
        _messages = updated;
        _nameController.clear();
        _messageController.clear();
      });

      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mensagem guardada neste dispositivo.'),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível guardar a mensagem.'),
        ),
      );
    }
  }

  Future<void> _deleteMessage(int index) async {
    final updated = [..._messages]..removeAt(index);

    try {
      await _mensagemService.salvarMensagens(updated);

      if (!mounted) return;

      setState(() {
        _messages = updated;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mensagem excluída deste aparelho.'),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível excluir a mensagem.'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensagens dos alunos'),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Icon(
                  Icons.mail_outline,
                  color: memorialGold,
                  size: 48,
                ),
                const SizedBox(height: 14),
                const Text(
                  'Uma palavra que fica',
                  style: TextStyle(
                    color: memorialText,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Escreva uma lembrança, um agradecimento ou algo que '
                  'gostaria que fizesse parte deste memorial.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _nameController,
                  maxLength: 50,
                  decoration: const InputDecoration(
                    labelText: 'Seu nome ou identificação',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _messageController,
                  maxLength: 600,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Sua mensagem',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.edit_note),
                  ),
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: _saveMessage,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Guardar mensagem'),
                ),
                const SizedBox(height: 26),
                Text(
                  'MURAL DA TURMA (${_messages.length})',
                  style: const TextStyle(
                    color: memorialGold,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 10),
                if (_messages.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(18),
                      child: Text(
                        'As primeiras mensagens podem começar aqui. '
                        'Cada registro fica guardado localmente neste aparelho.',
                        style: TextStyle(
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ...List.generate(_messages.length, (index) {
                  final item = _messages[index];

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.nome,
                                  style: const TextStyle(
                                    color: memorialGold,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Excluir mensagem deste aparelho',
                                onPressed: () => _deleteMessage(index),
                                icon: const Icon(
                                  Icons.delete_outline,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.texto,
                            style: const TextStyle(height: 1.6),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
    );
  }
}
