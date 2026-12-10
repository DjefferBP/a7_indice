import 'package:flutter_test/flutter_test.dart';

import '../apoio/api_falsa.dart';
import '../apoio/robo.dart';

Future<void> t09FallbackLocal(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await _apagarCache(robo);
  await _abrirComApiEmTimeout(robo);

  await robo.abrirConfiguracoes();
  robo.conferirConectividade(
    situacao: 'Offline',
    fonte: 'Local',
    quantidade: 4,
  );
}

Future<void> _apagarCache(Robo robo) async {
  await robo.restaurarDados();
  expect(robo.textoEm('info_cache', 'Sem cache'), findsOneWidget);
}

Future<void> _abrirComApiEmTimeout(Robo robo) async {
  robo.api.modo = ModoApi.timeout;
  await robo.abrirApp();
  await robo.aguardarToast('Sem conexão. Usando categorias locais.');
  expect(
    robo.api.desdeCategorias.elapsed,
    lessThan(const Duration(milliseconds: 3500)),
  );
  await robo.aguardar(
    robo.textoEm('indicador_conexao', 'Offline · Fonte: Local'),
  );
}
