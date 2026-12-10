import 'dart:async';

import 'package:flutter/foundation.dart';

class ToastControlador extends ChangeNotifier {
  static const _duracao = Duration(seconds: 2);

  Timer? _temporizador;
  String? _mensagem;

  String? get mensagem => _mensagem;

  void mostrar(String mensagem) {
    _temporizador?.cancel();
    _mensagem = mensagem;
    notifyListeners();
    _temporizador = Timer(_duracao, () {
      _mensagem = null;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    super.dispose();
  }
}
