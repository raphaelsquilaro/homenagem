import 'package:flutter/material.dart';
import '../main.dart';

class LaboratorioScreen extends StatefulWidget {
  const LaboratorioScreen({super.key});

  @override
  State<LaboratorioScreen> createState() => _LaboratorioScreenState();
}

class _LaboratorioScreenState extends State<LaboratorioScreen> {
  int _selected = -1;
  bool _answered = false;

  final List<String> _options = [
    'Começar a programar sem entender o problema',
    'Compreender o problema e dividir a solução em etapas',
    'Criar tabelas no banco antes de conhecer os dados',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laboratório do conhecimento')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.account_tree_outlined,
              color: memorialGold, size: 48),
          const SizedBox(height: 16),
          const Text(
            'Pensar como quem programa',
            style: TextStyle(
              color: memorialText,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'A lógica começa antes do código: primeiro entendemos '
            'o problema, depois organizamos os passos para resolvê-lo.',
            style: TextStyle(color: Colors.white70, height: 1.6),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('DESAFIO DE LÓGICA',
                      style: TextStyle(
                        color: memorialGold,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      )),
                  const SizedBox(height: 12),
                  const Text(
                    'Qual é o melhor primeiro passo ao resolver um problema '
                    'com programação?',
                    style: TextStyle(fontSize: 17, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(_options.length, (index) {
                    return RadioListTile<int>(
                      value: index,
                      groupValue: _selected,
                      contentPadding: EdgeInsets.zero,
                      activeColor: memorialGold,
                      title: Text(_options[index]),
                      onChanged: _answered
                          ? null
                          : (value) => setState(() => _selected = value!),
                    );
                  }),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _selected < 0 || _answered
                        ? null
                        : () => setState(() => _answered = true),
                    child: const Text('Conferir resposta'),
                  ),
                  if (_answered) ...[
                    const SizedBox(height: 14),
                    Text(
                      _selected == 1
                          ? 'Isso mesmo! Entender e dividir o problema em etapas '
                              'ajuda a criar uma solução clara.'
                          : 'Quase! O primeiro passo é entender o problema e '
                              'dividi-lo em etapas antes de escrever o código.',
                      style: TextStyle(
                        color: _selected == 1
                            ? Colors.lightGreenAccent
                            : memorialGold,
                        height: 1.5,
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() {
                        _selected = -1;
                        _answered = false;
                      }),
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const _KnowledgeTile(
            title: 'Levantamento de requisitos',
            detail: 'Descobrir o que as pessoas precisam antes de construir.',
            icon: Icons.checklist,
          ),
          const _KnowledgeTile(
            title: 'MySQL',
            detail: 'Organizar dados em estruturas que podem ser consultadas.',
            icon: Icons.storage,
          ),
          const _KnowledgeTile(
            title: 'Java',
            detail: 'Transformar ideias e regras em programas executáveis.',
            icon: Icons.coffee,
          ),
        ],
      ),
    );
  }
}

class _KnowledgeTile extends StatelessWidget {
  const _KnowledgeTile({
    required this.title,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String detail;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: memorialGold, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(detail, style: const TextStyle(height: 1.4)),
        ),
      ),
    );
  }
}
