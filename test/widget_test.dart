import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:album_copa/database/figurinha_dao.dart';
import 'package:album_copa/main.dart';

void main() {
  setUp(() async {
    final Directory tempDir = await Directory.systemTemp.createTemp(
      'album_copa_test',
    );
    Hive.init(tempDir.path);
    await Hive.openBox('figurinhasBox');
    await FigurinhaDao.inicializarDados();
  });

  tearDown(() async {
    await Hive.close();
  });

  testWidgets('mostra tela inicial do album', (WidgetTester tester) async {
    await tester.pumpWidget(const AlbumCopaApp());

    expect(find.text('\u00c1lbum da Copa'), findsWidgets);
    expect(find.text('In\u00edcio'), findsWidgets);
    expect(find.text('Pa\u00edses'), findsWidgets);
    expect(find.text('Repetidas'), findsWidgets);
    expect(find.text('Sobre'), findsWidgets);
  });
}
