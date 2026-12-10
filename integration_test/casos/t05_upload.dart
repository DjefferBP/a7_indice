import 'package:flutter_test/flutter_test.dart';

import 'package:a7_indice_djeffer/utils/validadores.dart';

import '../apoio/robo.dart';

Future<void> t05Upload(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.abrirFormulario();
  await robo.preencherFormulario(
    tipo: 'despesa',
    descricao: 'Mercado Bom Preço',
    valor: '100',
    categoria: 'Alimentação',
    data: hoje(),
  );
  await robo.tocarChave('campo_anexar');

  await _conferirImagemObrigatoria(robo);
  await _conferirArquivoRecusado(robo, 'nota_fiscal.pdf');
  await _conferirArquivoRecusado(robo, 'foto_acima_5mb.jpg');
  await _salvarComImagemValida(robo);
  await _conferirAnexoNaLista(robo);
  await _conferirImagemNoDetalhe(robo);
}

Future<void> _escolherArquivo(Robo robo, String arquivo) async {
  robo.seletor.proximoArquivo = arquivo;
  await robo.tocarChave('botao_imagem');
  await robo.aguardar(find.text(arquivo));
}

Future<void> _conferirImagemObrigatoria(Robo robo) async {
  await robo.salvar();
  expect(find.text(mensagemComprovanteAusente), findsOneWidget);
}

Future<void> _conferirArquivoRecusado(Robo robo, String arquivo) async {
  await _escolherArquivo(robo, arquivo);
  expect(find.text(mensagemComprovanteInvalido), findsNothing);
  await robo.salvar();
  expect(find.text(mensagemComprovanteInvalido), findsOneWidget);
  expect(find.text('Nova transação'), findsOneWidget);
}

Future<void> _salvarComImagemValida(Robo robo) async {
  await _escolherArquivo(robo, 'comprovante_mercado.jpg');
  await robo.salvar();
  await robo.aguardarToast('Transação salva');
}

Future<void> _conferirAnexoNaLista(Robo robo) async {
  await robo.abrirTransacoes();
  expect(find.text('1 resultado'), findsOneWidget);
  expect(robo.porChave('icone_anexo'), findsOneWidget);
}

Future<void> _conferirImagemNoDetalhe(Robo robo) async {
  await robo.tocar(find.text('Mercado Bom Preço'));
  expect(find.text('Detalhe da transação'), findsOneWidget);
  await robo.aguardarImagem('imagem_comprovante');
}
