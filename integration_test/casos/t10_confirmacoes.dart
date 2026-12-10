import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../apoio/robo.dart';

Future<void> t10Confirmacoes(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.carregarExemplo();

  await _cancelarRestauracao(robo);
  await _confirmarRestauracao(robo);
}

Future<void> _cancelarRestauracao(Robo robo) async {
  await robo.tocarChave('botao_restaurar');
  await robo.tocarChave('botao_cancelar');
  await robo.abrirTransacoes();
  expect(find.text('4 resultados'), findsOneWidget);
}

Future<void> _confirmarRestauracao(Robo robo) async {
  await robo.restaurarDados();
  await robo.abrirTransacoes();
  expect(find.text('0 resultados'), findsOneWidget);
  expect(find.text('Nenhuma transação encontrada'), findsOneWidget);

  await robo.abrirInicio();
  expect(robo.tester.widget<Text>(robo.porChave('saldo')).data, 'R\$ 0,00');
}
