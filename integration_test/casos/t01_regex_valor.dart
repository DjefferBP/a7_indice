import 'package:a7_indice_djeffer/utils/validadores.dart';
import 'package:flutter_test/flutter_test.dart';

import '../apoio/robo.dart';

Future<void> t01RegexValor(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.abrirFormulario();
  await robo.preencherFormulario(
    tipo: 'receita',
    descricao: 'Teste do valor',
    categoria: 'Salário',
    data: hoje(),
  );

  for (final valor in ['abc', '12,345', '-5', '1.000,00']) {
    await _conferirValorRecusado(robo, valor);
  }
  await _conferirValorAceito(robo);
  await _conferirUnicaTransacaoGravada(robo);
}

Future<void> _conferirValorRecusado(Robo robo, String valor) async {
  await robo.digitar('campo_valor', valor);
  await robo.salvar();
  expect(robo.textoEm('campo_valor', valor), findsOneWidget);
  expect(robo.textoEm('grupo_valor', mensagemValorFormato), findsOneWidget);
  expect(robo.porChave('toast'), findsNothing);
}

Future<void> _conferirValorAceito(Robo robo) async {
  await robo.digitar('campo_valor', '12,5');
  await robo.salvar();
  await robo.aguardarToast('Transação salva');
  expect(find.text(mensagemValorFormato), findsNothing);
  expect(find.text('Olá, Alex!'), findsOneWidget);
  expect(robo.textoEm('total_receitas', 'R\$ 12,50'), findsOneWidget);
}

Future<void> _conferirUnicaTransacaoGravada(Robo robo) async {
  await robo.abrirTransacoes();
  expect(find.text('1 resultado'), findsOneWidget);
  expect(find.text('+ R\$ 12,50'), findsOneWidget);
}
