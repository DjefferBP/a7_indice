import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:a7_indice_djeffer/widgets/item_transacao.dart';

import '../apoio/robo.dart';

Future<void> t06Filtros(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.carregarExemplo();
  await robo.abrirTransacoes();

  await _filtrarDespesasDeAlimentacao(robo);
  await _filtrarPeriodo(robo);
  await _limparFiltros(robo);
  await _filtrarReceitasDeTransporte(robo);
}

Future<void> _filtrarDespesasDeAlimentacao(Robo robo) async {
  await robo.tocar(robo.textoEm('filtro_tipo', 'Despesas'));
  await robo.escolherCategoria('filtro_categoria', 'Alimentação');
  expect(find.text('2 resultados'), findsOneWidget);
  expect(find.byType(ItemTransacao), findsNWidgets(2));
  expect(find.text('Almoço'), findsOneWidget);
  expect(find.text('Mercado Bom Preço'), findsOneWidget);
}

Future<void> _filtrarPeriodo(Robo robo) async {
  await robo.escolherData('filtro_data_inicial', DateTime(2026, 11, 3));
  await robo.escolherData('filtro_data_final', DateTime(2026, 11, 30));
  expect(find.text('1 resultado'), findsOneWidget);
  expect(find.byType(ItemTransacao), findsOneWidget);
  expect(find.text('Almoço'), findsOneWidget);
}

Future<void> _limparFiltros(Robo robo) async {
  await robo.tocarChave('botao_limpar_filtros');
  expect(find.text('4 resultados'), findsOneWidget);
  await _rolarAteOFim(robo);
  expect(_descricoesNaTela(robo), [
    'Almoço',
    'Combustível',
    'Mercado Bom Preço',
    'Salário novembro',
  ]);
}

Future<void> _filtrarReceitasDeTransporte(Robo robo) async {
  await robo.tocar(robo.textoEm('filtro_tipo', 'Receitas'));
  await robo.escolherCategoria('filtro_categoria', 'Transporte');
  expect(find.text('0 resultados'), findsOneWidget);
  expect(find.text('Nenhuma transação encontrada'), findsOneWidget);
  expect(find.byType(ItemTransacao), findsNothing);
}

Future<void> _rolarAteOFim(Robo robo) async {
  await robo.tester.scrollUntilVisible(
    find.text('Salário novembro'),
    100,
    scrollable: find.byType(Scrollable).first,
  );
  await robo.tester.pumpAndSettle();
}

List<String> _descricoesNaTela(Robo robo) => robo.tester
    .widgetList<ItemTransacao>(find.byType(ItemTransacao))
    .map((item) => item.transacao.descricao)
    .toList();
