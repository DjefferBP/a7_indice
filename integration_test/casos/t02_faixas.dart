import 'package:flutter_test/flutter_test.dart';

import '../../lib/utils/validadores.dart';
import '../apoio/robo.dart';

Future<void> t02Faixas(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.abrirFormulario();
  await robo.preencherFormulario(
    tipo: 'receita',
    descricao: 'Teste de faixas',
    categoria: 'Salário',
  );

  await _conferirFaixaDoValor(robo, '0,00', aceito: false);
  await _conferirFaixaDoValor(robo, '0,01', aceito: true);
  await _conferirFaixaDoValor(robo, '100000,01', aceito: false);
  await _conferirFaixaDoValor(robo, '100000,00', aceito: true);

  await _conferirDataRecusada(robo, DateTime(2025, 12, 31));
  await _conferirDataRecusada(robo, amanha());

  await _salvarValorMaximo(robo);
  await _salvarValorMinimo(robo);
}

Future<void> _conferirFaixaDoValor(
  Robo robo,
  String valor, {
  required bool aceito,
}) async {
  await robo.digitar('campo_valor', valor);
  await robo.salvar();
  expect(robo.textoEm('grupo_data', mensagemData), findsOneWidget);
  expect(
    robo.textoEm('grupo_valor', mensagemValorFaixa),
    aceito ? findsNothing : findsOneWidget,
  );
  expect(robo.textoEm('grupo_valor', mensagemValorFormato), findsNothing);
}

Future<void> _conferirDataRecusada(Robo robo, DateTime data) async {
  await robo.escolherData('campo_data', data);
  expect(find.text(mensagemData), findsNothing);
  await robo.salvar();
  expect(robo.textoEm('grupo_data', mensagemData), findsOneWidget);
}

Future<void> _salvarValorMaximo(Robo robo) async {
  await robo.escolherData('campo_data', hoje());
  await robo.salvar();
  await robo.aguardarToast('Transação salva');
  expect(robo.textoEm('total_receitas', 'R\$ 100.000,00'), findsOneWidget);
}

Future<void> _salvarValorMinimo(Robo robo) async {
  await robo.abrirFormulario();
  await robo.preencherFormulario(
    tipo: 'despesa',
    descricao: 'Valor mínimo',
    valor: '0,01',
    categoria: 'Lazer',
    data: hoje(),
  );
  await robo.salvar();
  await robo.aguardarToast('Transação salva');
  expect(robo.textoEm('total_despesas', 'R\$ 0,01'), findsOneWidget);
  expect(find.text('R\$ 99.999,99'), findsOneWidget);
}
