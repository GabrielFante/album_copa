import 'package:flutter/material.dart';

import '../database/figurinha_dao.dart';
import '../widgets/pais_card.dart';
import '../widgets/resumo_card.dart';
import 'figurinhas_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int totalFigurinhas = 0;
  int figurinhasObtidas = 0;
  int figurinhasFaltantes = 0;
  int figurinhasRepetidas = 0;
  List<String> paises = [];

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  void carregarDados() {
    totalFigurinhas = FigurinhaDao.totalFigurinhas();
    figurinhasObtidas = FigurinhaDao.totalObtidas();
    figurinhasFaltantes = FigurinhaDao.totalFaltantes();
    figurinhasRepetidas = FigurinhaDao.totalRepetidas();
    paises = FigurinhaDao.listarPaises();
  }

  Future<void> abrirPais(String pais) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FigurinhasPage(pais: pais)),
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
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\u00c1lbum da Copa',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Acompanhe o que voc\u00ea j\u00e1 colou, o que falta e suas repetidas.',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ResumoCard(
          totalFigurinhas: totalFigurinhas,
          figurinhasObtidas: figurinhasObtidas,
          figurinhasFaltantes: figurinhasFaltantes,
          figurinhasRepetidas: figurinhasRepetidas,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progresso por pa\u00eds',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              '$figurinhasObtidas/$totalFigurinhas',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
        const SizedBox(height: 8),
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
