import 'package:material_ui/material_ui.dart';

import '../utils/tema.dart';
import 'icone.dart';

class Cabecalho extends StatelessWidget implements PreferredSizeWidget {
  const Cabecalho({
    super.key,
    required this.titulo,
    this.aoVoltar,
    this.acoes = const [],
  });

  static const _altura = 88.0;

  final String titulo;
  final VoidCallback? aoVoltar;
  final List<Widget> acoes;

  @override
  Size get preferredSize => const Size.fromHeight(_altura);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: _altura,
      automaticallyImplyLeading: false,
      backgroundColor: Cores.marinho,
      foregroundColor: Colors.white,
      centerTitle: false,
      titleSpacing: aoVoltar == null ? 32 : 8,
      leadingWidth: 72,
      leading: aoVoltar == null
          ? null
          : IconButton(
              key: const Key('botao_voltar'),
              tooltip: 'Voltar',
              onPressed: aoVoltar,
              icon: const Icone('voltar', cor: Colors.white),
            ),
      title: Text(
        titulo,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [...acoes, const SizedBox(width: 32)],
    );
  }
}
