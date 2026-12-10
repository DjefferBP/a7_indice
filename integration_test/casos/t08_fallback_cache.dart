import 'package:flutter_test/flutter_test.dart';

import '../apoio/api_falsa.dart';
import '../apoio/robo.dart';

Future<void> t08FallbackCache(WidgetTester tester) async {
  final robo = await Robo.abrirNormal(tester);
  await robo.abrirConfiguracoes();
  robo.conferirConectividade(situacao: 'Online', fonte: 'API', quantidade: 8);

  await _atualizarSemConexao(robo);
  robo.conferirConectividade(
    situacao: 'Offline',
    fonte: 'Cache',
    quantidade: 8,
  );
}

Future<void> _atualizarSemConexao(Robo robo) async {
  robo.api.modo = ModoApi.offline;
  await robo.tocarChave('botao_atualizar_categorias');
  await robo.aguardarToast('Sem conexão. Usando categorias em cache.');
}
