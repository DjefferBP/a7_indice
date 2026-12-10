import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../models/modelos.dart';

abstract interface class SeletorImagem {
  Future<Comprovante?> escolher();
}

class SeletorImagemGaleria implements SeletorImagem {
  final _seletor = ImagePicker();

  @override
  Future<Comprovante?> escolher() async {
    try {
      final arquivo = await _seletor.pickImage(source: ImageSource.gallery);
      if (arquivo == null) return null;
      return Comprovante(
        nome: arquivo.name,
        bytes: await arquivo.readAsBytes(),
      );
    } on PlatformException {
      return null;
    }
  }
}
