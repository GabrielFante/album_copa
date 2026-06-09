import 'package:flutter/material.dart';

import '../database/figurinha_dao.dart';
import '../models/figurinha.dart';
import '../widgets/figurinha_card.dart';
import 'detalhe_figurinha_page.dart';

class FigurinhasPage extends StatefulWidget {
  final String pais;

  const FigurinhasPage({super.key, required this.pais});

  @override
  State<FigurinhasPage> createState() => _FigurinhasPageState();
}

class _FigurinhasPageState extends State<FigurinhasPage> {
  String filtroAtual = 'Todas';
  List<Figurinha> figurinhas = [];

  @override
  void initState() {
    super.initState();
    carregarFigurinhas();
  }

  void carregarFigurinhas() {
    figurinhas = FigurinhaDao.listarPorPais(widget.pais);
  }

  List<Figurinha> get figurinhasFiltradas {
    if (filtroAtual == 'Obtidas') {
      return figurinhas.where((figurinha) => figurinha.tenho).toList();
    }

    if (filtroAtual == 'Faltantes') {
      return figurinhas.where((figurinha) => !figurinha.tenho).toList();
    }

    if (filtroAtual == 'Repetidas') {
      return figurinhas.where((figurinha) => figurinha.repetidas > 0).toList();
    }

    return figurinhas;
  }

  Future<void> abrirDetalhes(Figurinha figurinha) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheFigurinhaPage(figurinha: figurinha),
      ),
    );

    if (mounted) {
      setState(carregarFigurinhas);
    }
  }

  @override
  Widget build(BuildContext context) {
    final int total = figurinhas.length;
    final int obtidas = figurinhas.where((figurinha) => figurinha.tenho).length;
    final int faltantes = total - obtidas;
    final double percentual = total == 0 ? 0 : obtidas / total;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pais),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$obtidas/$total coladas',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Faltam $faltantes',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: percentual,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(10),
                      backgroundColor: Colors.grey.shade200,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: [
                        _FiltroChip(
                          texto: 'Todas',
                          filtroAtual: filtroAtual,
                          onSelected: mudarFiltro,
                        ),
                        _FiltroChip(
                          texto: 'Obtidas',
                          filtroAtual: filtroAtual,
                          onSelected: mudarFiltro,
                        ),
                        _FiltroChip(
                          texto: 'Faltantes',
                          filtroAtual: filtroAtual,
                          onSelected: mudarFiltro,
                        ),
                        _FiltroChip(
                          texto: 'Repetidas',
                          filtroAtual: filtroAtual,
                          onSelected: mudarFiltro,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: figurinhasFiltradas.isEmpty
                ? const Center(child: Text('Nenhuma figurinha encontrada.'))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                    itemCount: figurinhasFiltradas.length,
                    itemBuilder: (context, index) {
                      final Figurinha figurinha = figurinhasFiltradas[index];

                      return FigurinhaCard(
                        figurinha: figurinha,
                        onTap: () => abrirDetalhes(figurinha),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void mudarFiltro(String filtro) {
    setState(() {
      filtroAtual = filtro;
    });
  }
}

class _FiltroChip extends StatelessWidget {
  final String texto;
  final String filtroAtual;
  final ValueChanged<String> onSelected;

  const _FiltroChip({
    required this.texto,
    required this.filtroAtual,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bool selecionado = texto == filtroAtual;

    return ChoiceChip(
      label: Text(texto),
      selected: selecionado,
      onSelected: (_) => onSelected(texto),
    );
  }
}
