import 'package:flutter_test/flutter_test.dart';

import 'package:a7_indice_djeffer/utils/validadores.dart';

import '../apoio/robo.dart';

Future<void> t04CamposDependentes(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.abrirFormulario();

  await _escolherDespesaAlimentacao(robo);
  await _trocarParaReceita(robo);
  await _conferirCategoriaObrigatoria(robo);
  await _conferirSomenteReceitas(robo);
}

Future<void> _escolherDespesaAlimentacao(Robo robo) async {
  await robo.tocarChave('tipo_despesa');
  await robo.escolherCategoria('campo_categoria', 'Alimentação');
  expect(robo.textoEm('campo_categoria', 'Alimentação'), findsOneWidget);
}

Future<void> _trocarParaReceita(Robo robo) async {
  await robo.tocarChave('tipo_receita');
  expect(robo.textoEm('campo_categoria', 'Alimentação'), findsNothing);
  expect(
    robo.textoEm('campo_categoria', 'Escolha a categoria'),
    findsOneWidget,
  );
}

Future<void> _conferirCategoriaObrigatoria(Robo robo) async {
  await robo.salvar();
  expect(robo.textoEm('grupo_categoria', mensagemCategoria), findsOneWidget);
}

Future<void> _conferirSomenteReceitas(Robo robo) async {
  const receitas = ['Salário', 'Freelance', 'Outras receitas'];
  const despesas = ['Alimentação', 'Transporte', 'Moradia', 'Lazer', 'Saúde'];

  await robo.tocarChave('campo_categoria');
  for (final nome in receitas) {
    expect(find.text(nome), findsOneWidget);
  }
  for (final nome in despesas) {
    expect(find.text(nome), findsNothing);
  }
}
