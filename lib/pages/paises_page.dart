import 'package:flutter/material.dart';

import '../database/figurinha_dao.dart';
import '../widgets/pais_card.dart';
import 'figurinhas_page.dart';

class PaisesPage extends StatefulWidget {
  const PaisesPage({super.key});

  @override
  State<PaisesPage> createState() => _PaisesPageState();
}

class _PaisesPageState extends State<PaisesPage> {
  List<String> paises = [];

  @override
  void initState() {
    super.initState();
    carregarPaises();
  }

  void carregarPaises() {
    paises = FigurinhaDao.listarPaises();
  }

  Future<void> abrirPais(String pais) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FigurinhasPage(pais: pais)),
    );

    if (mounted) {
      setState(carregarPaises);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Sele\u00e7\u00f5es e p\u00e1ginas do \u00e1lbum',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Toque em um pa\u00eds para ver as figurinhas daquela p\u00e1gina.',
          style: TextStyle(color: Colors.grey.shade700),
        ),
        const SizedBox(height: 12),
        for (final String pais in paises)
          PaisCard(
            nome: pais,
            totalFigurinhas: FigurinhaDao.totalPorPais(pais),
            figurinhasObtidas: FigurinhaDao.obtidasPorPais(pais),
            figurinhasRepetidas: FigurinhaDao.repetidasPorPais(pais),
            percentual: FigurinhaDao.percentualPorPais(pais),
            onTap: () => abrirPais(pais),
          ),
      ],
    );
  }
}
