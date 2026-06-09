import 'package:flutter/material.dart';

class PaisCard extends StatelessWidget {
  final String nome;
  final int totalFigurinhas;
  final int figurinhasObtidas;
  final int figurinhasRepetidas;
  final double percentual;
  final VoidCallback onTap;

  const PaisCard({
    super.key,
    required this.nome,
    required this.totalFigurinhas,
    required this.figurinhasObtidas,
    required this.figurinhasRepetidas,
    required this.percentual,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    child: Icon(
                      Icons.flag,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nome,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '$figurinhasObtidas/$totalFigurinhas no \u00e1lbum',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: percentual,
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
                backgroundColor: Colors.grey.shade200,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                'Repetidas: $figurinhasRepetidas',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
