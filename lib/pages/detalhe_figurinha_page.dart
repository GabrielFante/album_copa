import 'package:flutter/material.dart';

import '../database/figurinha_dao.dart';
import '../models/figurinha.dart';

class DetalheFigurinhaPage extends StatefulWidget {
  final Figurinha figurinha;

  const DetalheFigurinhaPage({super.key, required this.figurinha});

  @override
  State<DetalheFigurinhaPage> createState() => _DetalheFigurinhaPageState();
}

class _DetalheFigurinhaPageState extends State<DetalheFigurinhaPage> {
  late Figurinha figurinha;

  @override
  void initState() {
    super.initState();
    figurinha = widget.figurinha;
  }

  Future<void> salvarAlteracao(Figurinha novaFigurinha, String mensagem) async {
    await FigurinhaDao.atualizar(novaFigurinha);

    setState(() {
      figurinha = novaFigurinha;
    });

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensagem)));
  }

  Future<void> marcarComoTenho() async {
    await salvarAlteracao(
      figurinha.copyWith(tenho: true),
      'Figurinha marcada como tenho.',
    );
  }

  Future<void> marcarComoFaltando() async {
    await salvarAlteracao(
      figurinha.copyWith(tenho: false, repetidas: 0),
      'Figurinha marcada como faltando.',
    );
  }

  Future<void> adicionarRepetida() async {
    await salvarAlteracao(
      figurinha.copyWith(tenho: true, repetidas: figurinha.repetidas + 1),
      'Repetida adicionada.',
    );
  }

  Future<void> removerRepetida() async {
    if (figurinha.repetidas == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('N\u00e3o h\u00e1 repetidas para remover.'),
        ),
      );
      return;
    }

    await salvarAlteracao(
      figurinha.copyWith(repetidas: figurinha.repetidas - 1),
      'Repetida removida.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color corStatus = figurinha.tenho ? Colors.green : Colors.orange;

    return Scaffold(
      appBar: AppBar(
        title: Text(figurinha.codigo),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Container(
                    height: 190,
                    decoration: BoxDecoration(
                      color: figurinha.tenho
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Icon(
                        figurinha.tipo == 'Escudo'
                            ? Icons.shield
                            : figurinha.tipo == 'Est\u00e1dio'
                            ? Icons.stadium
                            : figurinha.tipo == 'Especial'
                            ? Icons.star
                            : Icons.person,
                        size: 90,
                        color: figurinha.tenho
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    figurinha.nome,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    avatar: Icon(
                      figurinha.tenho
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: corStatus,
                    ),
                    label: Text(figurinha.tenho ? 'Tenho' : 'Faltando'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _LinhaDetalhe(titulo: 'Pa\u00eds', valor: figurinha.pais),
                  _LinhaDetalhe(titulo: 'C\u00f3digo', valor: figurinha.codigo),
                  _LinhaDetalhe(
                    titulo: 'N\u00famero',
                    valor: figurinha.numero.toString(),
                  ),
                  _LinhaDetalhe(titulo: 'Tipo', valor: figurinha.tipo),
                  _LinhaDetalhe(
                    titulo: 'Repetidas',
                    valor: figurinha.repetidas.toString(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    onPressed: marcarComoTenho,
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Marcar como tenho'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: marcarComoFaltando,
                    icon: const Icon(Icons.radio_button_unchecked),
                    label: const Text('Marcar como faltando'),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: adicionarRepetida,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar repetida'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: removerRepetida,
                    icon: const Icon(Icons.remove),
                    label: const Text('Remover repetida'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LinhaDetalhe extends StatelessWidget {
  final String titulo;
  final String valor;

  const _LinhaDetalhe({required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(titulo, style: TextStyle(color: Colors.grey.shade700)),
          ),
          Text(valor, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
