import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'database/figurinha_dao.dart';
import 'pages/home_page.dart';
import 'pages/paises_page.dart';
import 'pages/repetidas_page.dart';
import 'pages/sobre_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('figurinhasBox');
  await FigurinhaDao.inicializarDados();

  runApp(const AlbumCopaApp());
}

class AlbumCopaApp extends StatelessWidget {
  const AlbumCopaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Álbum da Copa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B8F3A)),
        scaffoldBackgroundColor: const Color(0xFFF4F7F5),
        useMaterial3: true,
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int indiceAtual = 0;

  final List<Widget> telas = const [
    HomePage(),
    PaisesPage(),
    RepetidasPage(),
    SobrePage(),
  ];

  final List<String> titulos = const [
    'Início',
    'Países',
    'Repetidas',
    'Sobre',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulos[indiceAtual]),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: telas[indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indiceAtual,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        onTap: (int novoIndice) {
          setState(() {
            indiceAtual = novoIndice;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: 'Países'),
          BottomNavigationBarItem(icon: Icon(Icons.repeat), label: 'Repetidas'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Sobre'),
        ],
      ),
    );
  }
}