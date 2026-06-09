import 'package:flutter/material.dart';

import '../database/figurinha_dao.dart';
import '../models/figurinha.dart';
import '../widgets/figurinha_card.dart';
import 'detalhe_figurinha_page.dart';

class RepetidasPage extends StatefulWidget {
  const RepetidasPage({super.key});

  @override
  State<RepetidasPage> createState() => _RepetidasPageState();
}

class _RepetidasPageState extends State<RepetidasPage> {
  List<Figurinha> repetidas = [];
  int totalRepetidas = 0;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  void carregarDados() {
    repetidas = FigurinhaDao.listarRepetidas();
    totalRepetidas = FigurinhaDao.totalRepetidas();
  }

  Future<void> abrirDetalhes(Figurinha figurinha) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheFigurinhaPage(figurinha: figurinha),
      ),
    );

    if (mounted) {
      setState(carregarDados);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.purple.withAlpha(31),
                  child: const Icon(Icons.repeat, color: Colors.purple),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$totalRepetidas repetidas no total',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${repetidas.length} tipos diferentes para trocar.',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (repetidas.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 60),
            child: Center(child: Text('Nenhuma figurinha repetida.')),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: repetidas.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final Figurinha figurinha = repetidas[index];

              return FigurinhaCard(
                figurinha: figurinha,
                onTap: () => abrirDetalhes(figurinha),
              );
            },
          ),
      ],
    );
  }
}
