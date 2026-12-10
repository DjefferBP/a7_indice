import 'package:flutter_test/flutter_test.dart';

import '../apoio/robo.dart';

Future<void> t07Conectividade(WidgetTester tester) async {
  final robo = await Robo.iniciar(tester);
  await robo.abrirApp();
  await robo.aguardar(robo.textoEm('indicador_conexao', 'Online · Fonte: API'));

  await robo.abrirConfiguracoes();
  robo.conferirConectividade(situacao: 'Online', fonte: 'API', quantidade: 8);
  expect(robo.textoEm('info_cache', 'Sem cache'), findsNothing);
}
