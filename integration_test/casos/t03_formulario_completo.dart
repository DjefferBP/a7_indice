import 'package:a7_indice_djeffer/utils/formatadores.dart';
import 'package:a7_indice_djeffer/widgets/item_transacao.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../apoio/robo.dart';

Future<void> t03FormularioCompleto(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.restaurarDados();
  await robo.abrirInicio();

  await _salvarSalario(robo);
  _conferirInicio(robo);
  await _conferirDetalhe(robo);
}

Future<void> _salvarSalario(Robo robo) async {
  await robo.abrirFormulario();
  await robo.preencherFormulario(
    tipo: 'receita',
    descricao: 'Salário dezembro',
    valor: '4200',
    categoria: 'Salário',
    data: hoje(),
  );
  await robo.tocarChave('campo_recorrente');
  await robo.salvar();
  await robo.aguardarToast('Transação salva');
}

void _conferirInicio(Robo robo) {
  expect(find.text('Olá, Alex!'), findsOneWidget);
  expect(robo.tester.widget<Text>(robo.porChave('saldo')).data, 'R\$ 4.200,00');
  expect(
    find.descendant(
      of: find.byType(ItemTransacao).first,
      matching: find.text('Salário dezembro'),
    ),
    findsOneWidget,
  );
}

Future<void> _conferirDetalhe(Robo robo) async {
  await robo.tocar(find.byType(ItemTransacao).first);
  expect(find.text('Detalhe da transação'), findsOneWidget);
  expect(find.text('Receita'), findsOneWidget);
  expect(find.text('Salário dezembro'), findsOneWidget);
  expect(find.text('+ R\$ 4.200,00'), findsOneWidget);
  expect(find.text('Salário'), findsOneWidget);
  expect(find.text(formatarData(hoje())), findsOneWidget);
  expect(robo.textoEm('detalhe_recorrente', 'Sim'), findsOneWidget);
}
