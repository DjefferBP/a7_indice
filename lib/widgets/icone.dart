import 'package:material_ui/material_ui.dart';

class Icone extends StatelessWidget {
  const Icone(this.nome, {super.key, this.tamanho = 24, this.cor});

  final String nome;
  final double tamanho;
  final Color? cor;

  @override
  Widget build(BuildContext context) => ImageIcon(
    AssetImage('assets/icones/$nome.png'),
    size: tamanho,
    color: cor,
  );
}
