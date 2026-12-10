import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../utils/tema.dart';
import 'icone.dart';

class IconeTipo extends StatelessWidget {
  const IconeTipo(this.tipo, {super.key});

  final TipoTransacao tipo;

  @override
  Widget build(BuildContext context) {
    final receita = tipo == TipoTransacao.receita;
    return CircleAvatar(
      radius: 24,
      backgroundColor: receita ? Cores.verdeClaro : Cores.vermelhoClaro,
      child: Icone(receita ? 'receita' : 'despesa', cor: corDoTipo(tipo)),
    );
  }
}

Color corDoTipo(TipoTransacao tipo) =>
    tipo == TipoTransacao.receita ? Cores.verde : Cores.vermelho;
