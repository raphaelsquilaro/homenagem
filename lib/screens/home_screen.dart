import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/section_card.dart';
import 'legado_screen.dart';
import 'laboratorio_screen.dart';
import 'memorias_screen.dart';
import 'mural_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
          children: [
            const Icon(Icons.auto_awesome, color: memorialGold, size: 46),
            const SizedBox(height: 18),
            const Text(
              'MARCELA RABONI',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: memorialGold,
                fontSize: 27,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.2,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Uma homenagem de seus alunos',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white60, letterSpacing: 0.5),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF26364B), Color(0xFF151F30)],
                ),
                border: Border.all(color: const Color(0x55D8B875)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('O que fica continua ensinando.',
                      style: TextStyle(
                        color: memorialText,
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      )),
                  SizedBox(height: 12),
                  Text(
                    'Ela nos ajudou a descobrir a lógica, a tecnologia '
                    'e aquilo que éramos capazes de construir juntos.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SectionCard(
              icon: Icons.auto_stories,
              title: 'História e legado',
              description: 'A jornada que começou na sala de aula.',
              onTap: () => _open(context, const LegadoScreen()),
            ),
            SectionCard(
              icon: Icons.code,
              title: 'Laboratório do conhecimento',
              description: 'Explore lógica, requisitos, MySQL e Java.',
              onTap: () => _open(context, const LaboratorioScreen()),
            ),
            SectionCard(
              icon: Icons.photo_library_outlined,
              title: 'Fotos e lembranças',
              description: 'Um espaço para guardar momentos da turma.',
              onTap: () => _open(context, const MemoriasScreen()),
            ),
            SectionCard(
              icon: Icons.menu_book_outlined,
              title: 'Mensagens dos alunos',
              description: 'Registre uma lembrança ou agradecimento.',
              onTap: () => _open(context, const MuralScreen()),
            ),
            const SizedBox(height: 16),
            const Text(
              'Feito com carinho e gratidão pela turma.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
