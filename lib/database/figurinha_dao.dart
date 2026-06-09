import 'package:hive_flutter/hive_flutter.dart';

import '../data/album_data.dart';
import '../models/figurinha.dart';

class FigurinhaDao {
  static Box get _box => Hive.box('figurinhasBox');

  static Future<void> inicializarDados() async {
    if (_box.isEmpty) {
      for (final Figurinha figurinha in AlbumData.figurinhasIniciais) {
        await salvar(figurinha);
      }
    }
  }

  static List<Figurinha> listarTodas() {
    final List<Figurinha> figurinhas = _box.values.map(_converter).toList();
    figurinhas.sort((a, b) => a.numero.compareTo(b.numero));
    return figurinhas;
  }

  static List<String> listarPaises() {
    final List<String> paises = [];

    for (final Figurinha figurinha in listarTodas()) {
      if (!paises.contains(figurinha.pais)) {
        paises.add(figurinha.pais);
      }
    }

    return paises;
  }

  static List<Figurinha> listarPorPais(String pais) {
    return listarTodas().where((figurinha) => figurinha.pais == pais).toList();
  }

  static List<Figurinha> listarRepetidas() {
    return listarTodas().where((figurinha) => figurinha.repetidas > 0).toList();
  }

  static Figurinha? buscarPorCodigo(String codigo) {
    final dynamic valor = _box.get(codigo);

    if (valor == null) {
      return null;
    }

    return _converter(valor);
  }

  static Future<void> salvar(Figurinha figurinha) async {
    await _box.put(figurinha.codigo, figurinha.toMap());
  }

  static Future<void> atualizar(Figurinha figurinha) async {
    await salvar(figurinha);
  }

  static int totalFigurinhas() {
    return listarTodas().length;
  }

  static int totalObtidas() {
    return listarTodas().where((figurinha) => figurinha.tenho).length;
  }

  static int totalFaltantes() {
    return totalFigurinhas() - totalObtidas();
  }

  static int totalRepetidas() {
    return listarTodas().fold(
      0,
      (total, figurinha) => total + figurinha.repetidas,
    );
  }

  static int totalPorPais(String pais) {
    return listarPorPais(pais).length;
  }

  static int obtidasPorPais(String pais) {
    return listarPorPais(pais).where((figurinha) => figurinha.tenho).length;
  }

  static int faltantesPorPais(String pais) {
    return totalPorPais(pais) - obtidasPorPais(pais);
  }

  static int repetidasPorPais(String pais) {
    return listarPorPais(
      pais,
    ).fold(0, (total, figurinha) => total + figurinha.repetidas);
  }

  static double percentualPorPais(String pais) {
    final int total = totalPorPais(pais);

    if (total == 0) {
      return 0;
    }

    return obtidasPorPais(pais) / total;
  }

  static Figurinha _converter(dynamic valor) {
    final Map map = Map.from(valor as Map);
    return Figurinha.fromMap(map);
  }
}
