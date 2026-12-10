import 'dart:io';

import 'package:flutter/services.dart';

enum ModoApi { normal, offline, timeout }

class ApiFalsa {
  ApiFalsa._(this._servidor, this._categorias) {
    _servidor.listen(_responder);
  }

  final HttpServer _servidor;
  final String _categorias;
  final Stopwatch desdeCategorias = Stopwatch();

  ModoApi modo = ModoApi.normal;

  String get url => 'http://127.0.0.1:${_servidor.port}';

  static Future<ApiFalsa> iniciar() async {
    final categorias = await rootBundle.loadString(
      'assets/data/categorias_api.json',
    );

    final servidor = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    return ApiFalsa._(servidor, categorias);
  }

  Future<void> encerrar() => _servidor.close(force: true);

  Future<void> _responder(HttpRequest requisicao) async {
    final pedeCategorias = requisicao.uri.path == '/api/d/categorias';
    if (pedeCategorias) {
      desdeCategorias
        ..reset()
        ..start();
    }
    switch (modo) {
      case ModoApi.normal:
        requisicao.response.headers.contentType = ContentType.json;
        requisicao.response.write(
          pedeCategorias ? _categorias : '{"status":"ok"}',
        );
        await requisicao.response.close();
      case ModoApi.offline:
        final conexao = await requisicao.response.detachSocket(
          writeHeaders: false,
        );
        conexao.destroy();
      case ModoApi.timeout:
        break;
    }
  }
}
