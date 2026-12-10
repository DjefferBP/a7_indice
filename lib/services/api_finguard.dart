import 'dart:convert';
import 'dart:io';

import 'package:a7_indice_djeffer/models/modelos.dart';

class ApiFinGuard {
  ApiFinGuard({String? urlBase}) : urlBase = urlBase ?? _urlPadrao();

  static const _limite = Duration(seconds: 3);

  final String urlBase;

  static String _urlPadrao() =>
      Platform.isAndroid ? 'http://10.0.2.2:3100' : 'http://localhost:3100';

  Future<bool> estaOnline() async {
    try {
      final json = await _obterJson('/api/d/health');
      return json is Map<String, dynamic> && json['status'] == 'ok';
    } on Object {
      return false;
    }
  }

  Future<Object?> _obterJson(String caminho) async {
    final cliente = HttpClient();
    try {
      return await _requisitar(cliente, caminho).timeout(_limite);
    } finally {
      cliente.close(force: true);
    }
  }

  Future<List<Categoria>?> buscarCategorias() async {
    try {
      return Categoria.listaDeJson(await _obterJson('/api/d/categorias'));
    } on Object {
      return null;
    }
  }

  Future<Object?> _requisitar(HttpClient cliente, String urlCaminho) async {
    final requisicao = await cliente.getUrl(Uri.parse('$urlBase$urlCaminho'));
    final resposta = await requisicao.close();
    if (resposta.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${resposta.statusCode}');
    }
    return jsonDecode(await resposta.transform(utf8.decoder).join());
  }
}
