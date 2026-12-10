import 'package:a7_indice_djeffer/models/modelos.dart';
import 'package:a7_indice_djeffer/services/seletor_imagem.dart';

import 'package:flutter/services.dart';

class SeletorFalso implements SeletorImagem {
  String? proximoArquivo;

  @override
  Future<Comprovante?> escolher() async {
    final nome = proximoArquivo;
    if (nome == null) return null;
    final dados = await rootBundle.load('assets/data/comprovantes/$nome');
    return Comprovante(
      nome: nome,
      bytes: dados.buffer.asUint8List(dados.offsetInBytes, dados.lengthInBytes),
    );
  }
}
