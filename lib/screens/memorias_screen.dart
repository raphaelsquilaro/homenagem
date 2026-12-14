import 'package:flutter/material.dart';
import '../main.dart';

class MemoriasScreen extends StatelessWidget {
  const MemoriasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fotos e lembranças')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Icon(Icons.photo_library_outlined,
              color: memorialGold, size: 52),
          const SizedBox(height: 18),
          const Text(
            'Momentos que merecem permanecer',
            style: TextStyle(
              color: memorialText,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Este espaço está preparado para receber fotos autorizadas, '
            'registros de atividades, projetos e lembranças da turma. '
            'As imagens serão incluídas no aparelho ou no pacote do aplicativo, '
            'sem precisar de conexão com a internet.',
            style: TextStyle(color: Colors.white70, height: 1.7),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: memorialPanel,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0x55D8B875)),
            ),
            child: const Column(
              children: [
                Icon(Icons.add_photo_alternate_outlined,
                    size: 46, color: memorialGold),
                SizedBox(height: 12),
                Text(
                  'Galeria da turma',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  'Adicione aqui fotografias que a turma tenha autorização '
                  'para compartilhar.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Sugestão: cada foto pode ter uma legenda com a data, o contexto '
            'e uma pequena lembrança escrita por um aluno.',
            style: TextStyle(color: memorialGold, height: 1.6),
          ),
        ],
      ),
    );
  }
}
