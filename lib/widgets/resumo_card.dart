import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ResumoCard extends StatelessWidget {
  final int totalFigurinhas;
  final int figurinhasObtidas;
  final int figurinhasFaltantes;
  final int figurinhasRepetidas;

  const ResumoCard({
    super.key,
    required this.totalFigurinhas,
    required this.figurinhasObtidas,
    required this.figurinhasFaltantes,
    required this.figurinhasRepetidas,
  });

  @override
  Widget build(BuildContext context) {
    final double percentual = totalFigurinhas == 0
        ? 0
        : figurinhasObtidas / totalFigurinhas;
    final double percentualLimitado = percentual.clamp(0, 1).toDouble();

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progresso do \u00e1lbum',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Faltam $figurinhasFaltantes figurinhas para completar.',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
                CircularPercentIndicator(
                  radius: 50,
                  lineWidth: 10,
                  percent: percentualLimitado,
                  animation: true,
                  progressColor: Theme.of(context).colorScheme.primary,
                  backgroundColor: Colors.green.shade100,
                  center: Text(
                    '${(percentualLimitado * 100).toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _IndicadorResumo(
                  titulo: 'Total',
                  valor: totalFigurinhas.toString(),
                  icone: Icons.collections_bookmark,
                  cor: Colors.blue,
                ),
                _IndicadorResumo(
                  titulo: 'Obtidas',
                  valor: figurinhasObtidas.toString(),
                  icone: Icons.check_circle,
                  cor: Colors.green,
                ),
                _IndicadorResumo(
                  titulo: 'Faltantes',
                  valor: figurinhasFaltantes.toString(),
                  icone: Icons.radio_button_unchecked,
                  cor: Colors.orange,
                ),
                _IndicadorResumo(
                  titulo: 'Repetidas',
                  valor: figurinhasRepetidas.toString(),
                  icone: Icons.repeat,
                  cor: Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IndicadorResumo extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;
  final Color cor;

  const _IndicadorResumo({
    required this.titulo,
    required this.valor,
    required this.icone,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 142,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cor.withAlpha(26),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icone, color: cor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  valor,
                  style: TextStyle(
                    color: cor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  titulo,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
