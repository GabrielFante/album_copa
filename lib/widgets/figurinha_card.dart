import 'package:flutter/material.dart';

import '../models/figurinha.dart';

class FigurinhaCard extends StatelessWidget {
  final Figurinha figurinha;
  final VoidCallback onTap;

  const FigurinhaCard({
    super.key,
    required this.figurinha,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color corPrincipal = figurinha.tenho
        ? Theme.of(context).colorScheme.primary
        : Colors.grey.shade500;
    final Color corFundo = figurinha.tenho
        ? Colors.white
        : Colors.grey.shade100;

    return Card(
      elevation: 0,
      color: corFundo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: figurinha.tenho ? Colors.green.shade200 : Colors.grey.shade300,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '#${figurinha.numero}',
                    style: TextStyle(
                      color: corPrincipal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(
                    figurinha.tenho ? Icons.check_circle : Icons.lock_outline,
                    color: corPrincipal,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: figurinha.tenho
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    figurinha.tipo == 'Escudo'
                        ? Icons.shield
                        : figurinha.tipo == 'Est\u00e1dio'
                        ? Icons.stadium
                        : figurinha.tipo == 'Especial'
                        ? Icons.star
                        : Icons.person,
                    size: 46,
                    color: corPrincipal,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                figurinha.nome,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                figurinha.codigo,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
              ),
              if (figurinha.repetidas > 0) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple.withAlpha(31),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${figurinha.repetidas} repetida(s)',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.purple,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
