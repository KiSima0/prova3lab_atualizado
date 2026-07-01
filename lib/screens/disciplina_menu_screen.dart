import 'package:flutter/material.dart';

import 'atividades_screen.dart';
import 'anotacoes_screen.dart';

class DisciplinaMenuScreen extends StatelessWidget {
  final int disciplinaId;
  final String disciplinaNome;

  const DisciplinaMenuScreen({
    super.key,
    required this.disciplinaId,
    required this.disciplinaNome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(disciplinaNome),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'O que deseja gerenciar?',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('Atividades'),
                subtitle: const Text(
                  'Cadastrar, editar e excluir atividades',
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AtividadesScreen(
                        disciplinaId: disciplinaId,
                        disciplinaNome: disciplinaNome,
                      ),
                    ),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.note_alt),
                title: const Text('Anotações'),
                subtitle: const Text(
                  'Cadastrar, editar e excluir anotações',
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AnotacoesScreen(
                        disciplinaId: disciplinaId,
                        disciplinaNome: disciplinaNome,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}