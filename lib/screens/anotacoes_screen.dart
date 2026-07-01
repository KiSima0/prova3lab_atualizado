import 'package:flutter/material.dart';

import '../database/database_helper.dart';

class AnotacoesScreen extends StatefulWidget {

  final int disciplinaId;
  final String disciplinaNome;

  const AnotacoesScreen({
    super.key,
    required this.disciplinaId,
    required this.disciplinaNome,
  });

  @override
  State<AnotacoesScreen> createState() =>
      _AnotacoesScreenState();
}

class _AnotacoesScreenState
    extends State<AnotacoesScreen> {

  final DatabaseHelper db =
      DatabaseHelper.instance;

  Future<List<Map<String, dynamic>>>
      carregarAnotacoes() {
    return db.getAnotacoes(
      widget.disciplinaId,
    );
  }

  Future<void> excluir(int id) async {
    await db.deleteAnotacao(id);

    setState(() {});
  }

  Future<void> abrirFormulario({
    Map<String, dynamic>? anotacao,
  }) async {

    final tituloController =
        TextEditingController(
      text: anotacao?['titulo'] ?? '',
    );

    final conteudoController =
        TextEditingController(
      text: anotacao?['conteudo'] ?? '',
    );

    await showDialog(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: Text(
            anotacao == null
                ? 'Nova Anotação'
                : 'Editar Anotação',
          ),

          content: SingleChildScrollView(
            child: Column(
              children: [

                TextField(
                  controller:
                      tituloController,
                  decoration:
                      const InputDecoration(
                    labelText: 'Título',
                  ),
                ),

                TextField(
                  controller: conteudoController,
                  decoration: const InputDecoration(
                    labelText: 'Conteúdo',
                  ),
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () async {

                final dados = {
                  'titulo':
                      tituloController.text,

                   'conteudo': 
                      conteudoController.text,

                  'disciplinaId':
                      widget.disciplinaId,
                };

                if (anotacao == null) {

                  await db.insertAnotacao(
                    dados,
                  );

                } else {

                  await db.updateAnotacao(
                    anotacao['id'],
                    dados,
                  );
                }

                if (mounted) {
                  Navigator.pop(context);
                }

                setState(() {});
              },
              child: const Text(
                'Salvar',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.disciplinaNome,
        ),
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: carregarAnotacoes(),

        builder: (context, snapshot) {

            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
                return Center(
                    child: Text(
                        'Erro: ${snapshot.error}',
                    ),
                );
            }

          final anotacoes = snapshot.data!;


          if (anotacoes.isEmpty) {

            return const Center(
              child: Text(
                'Nenhuma anotação cadastrada',
              ),
            );
          }

          return ListView.builder(
            itemCount: anotacoes.length,

            itemBuilder:
                (context, index) {

              final anotacao =
                  anotacoes[index];

              return Card(
                margin:
                    const EdgeInsets.all(
                  12,
                ),

                child: ListTile(
                  title: Text(
                    anotacao['titulo'],
                  ),

                  subtitle: Text(
                    anotacao['conteudo'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  trailing: Row(
                    mainAxisSize:
                        MainAxisSize.min,

                    children: [

                      IconButton(
                        icon: const Icon(
                          Icons.edit,
                        ),

                        onPressed: () {
                          abrirFormulario(
                            anotacao:
                                anotacao,
                          );
                        },
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                        ),

                        onPressed: () {
                          excluir(
                            anotacao['id'],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: () {
          abrirFormulario();
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}