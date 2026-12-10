import 'package:a7_indice_djeffer/app.dart';
import 'package:a7_indice_djeffer/services/api_finguard.dart';
import 'package:a7_indice_djeffer/utils/formatadores.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'api_falsa.dart';
import 'seletor_falso.dart';

class Robo {
  Robo._(this.tester, this.api);

  final WidgetTester tester;
  final ApiFalsa api;
  final SeletorFalso seletor = SeletorFalso();

  static Future<Robo> iniciar(WidgetTester tester) async {
    final api = await ApiFalsa.iniciar();
    addTearDown(api.encerrar);
    return Robo._(tester, api);
  }

  static Future<Robo> abrirNormal(WidgetTester tester) async {
    final robo = await iniciar(tester);
    await robo.abrirApp();
    await robo.aguardar(find.text('Online · Fonte: API'));
    return robo;
  }

  Future<void> abrirApp() async {
    await tester.pumpWidget(
      FinGuardApp(
        key: UniqueKey(),
        api: ApiFinGuard(urlBase: api.url),
        seletorImagem: seletor,
      ),
    );
    await aguardar(find.text('Olá, Alex!'));
  }

  Future<void> aguardar(Finder alvo) async {
    final relogio = Stopwatch()..start();
    while (!tester.any(alvo)) {
      if (relogio.elapsed > const Duration(seconds: 15)) {
        fail('Não apareceu na tela: $alvo');
      }
      await tester.pump(const Duration(seconds: 1));
    }
  }

  Future<void> aguardarToast(String mensagem) => aguardar(
    find.descendant(of: porChave('toast'), matching: find.text(mensagem)),
  );

  Finder porChave(String chave) => find.byKey(Key(chave));

  Finder textoEm(String chave, String texto) =>
      find.descendant(of: porChave(chave), matching: find.text(texto));

  Future<void> tocar(Finder alvo) async {
    await tester.ensureVisible(alvo);
    await tester.pumpAndSettle();
    await tester.tap(alvo);
    await tester.pumpAndSettle();
  }

  Future<void> tocarChave(String chave) => tocar(porChave(chave));

  Future<void> digitar(String chave, String texto) async {
    await tester.ensureVisible(porChave(chave));
    await tester.pumpAndSettle();
    await tester.enterText(porChave(chave), texto);
    await tester.pumpAndSettle();
  }

  Future<void> escolherCategoria(String chave, String nome) async {
    await tocarChave(chave);
    await tocar(find.text(nome).last);
  }

  Future<void> escolherData(String chave, DateTime data) async {
    await tocarChave(chave);
    final calendario = find.byType(DatePickerDialog);
    await tocar(
      find.descendant(
        of: calendario,
        matching: find.byIcon(Icons.edit_outlined),
      ),
    );
    await tester.enterText(
      find.descendant(of: calendario, matching: find.byType(TextField)),
      formatarData(data),
    );
    await tocar(find.text('OK'));
    expect(textoEm(chave, formatarData(data)), findsOneWidget);
  }

  Future<void> abrirFormulario() => tocarChave('botao_nova_transacao');

  Future<void> preencherFormulario({
    required String tipo,
    required String descricao,
    required String categoria,
    String? valor,
    DateTime? data,
  }) async {
    await tocarChave('tipo_$tipo');
    await digitar('campo_descricao', descricao);
    if (valor != null) await digitar('campo_valor', valor);
    await escolherCategoria('campo_categoria', categoria);
    if (data != null) await escolherData('campo_data', data);
  }

  Future<void> salvar() => tocarChave('botao_salvar');

  Future<void> abrirInicio() => tocarChave('aba_inicio');

  Future<void> abrirTransacoes() => tocarChave('aba_transacoes');

  Future<void> abrirConfiguracoes() => tocarChave('aba_configuracoes');

  Future<void> restaurarDados() async {
    await abrirConfiguracoes();
    await tocarChave('botao_restaurar');
    await tocarChave('botao_confirmar');
    await aguardarToast('Dados restaurados');
  }

  Future<void> carregarExemplo() async {
    await abrirConfiguracoes();
    await tocarChave('botao_carregar_exemplo');
    await tocarChave('botao_confirmar');
    await aguardarToast('Dados de exemplo carregados');
  }

  void conferirConectividade({
    required String situacao,
    required String fonte,
    required int quantidade,
  }) {
    expect(textoEm('info_situacao', situacao), findsOneWidget);
    expect(textoEm('info_fonte', fonte), findsOneWidget);
    expect(textoEm('info_quantidade', '$quantidade'), findsOneWidget);
  }

  Future<void> aguardarImagem(String chave) => aguardar(
    find.descendant(
      of: porChave(chave),
      matching: find.byElementPredicate((elemento) {
        final objeto = elemento.renderObject;
        return objeto is RenderImage && objeto.image != null;
      }),
    ),
  );
}

DateTime hoje() {
  final agora = DateTime.now();
  return DateTime(agora.year, agora.month, agora.day);
}

DateTime amanha() => DateTime(hoje().year, hoje().month, hoje().day + 1);
