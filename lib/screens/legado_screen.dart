import 'package:flutter/material.dart';
import '../main.dart';

class LegadoScreen extends StatelessWidget {
  const LegadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('História e legado')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: const [
          Icon(Icons.auto_stories, color: memorialGold, size: 54),
          SizedBox(height: 22),
          Text(
            'Uma jornada que começou aprendendo',
            style: TextStyle(
              color: memorialText,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Marcela Raboni fez parte do início de uma jornada tecnológica. '
            'Na sala de aula, conceitos que pareciam novos foram se tornando '
            'ferramentas para pensar, criar e resolver problemas.',
            style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Lógica de programação, levantamento de requisitos, MySQL e Java '
            'representam mais do que conteúdos: são parte do caminho que '
            'a turma começou a trilhar com seus ensinamentos.',
            style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 16),
          ),
          SizedBox(height: 22),
          Text(
            'Este espaço pode receber uma linha do tempo com acontecimentos '
            'reais, frases lembradas pelos alunos e relatos revisados pela turma.',
            style: TextStyle(color: memorialGold, height: 1.7),
          ),
        ],
      ),
    );
  }
}
