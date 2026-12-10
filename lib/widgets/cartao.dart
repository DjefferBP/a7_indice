import 'package:material_ui/material_ui.dart';

class Cartao extends StatelessWidget {
  const Cartao({
    super.key,
    required this.child,
    this.espacamento = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsets espacamento;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFDCE4EF)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: espacamento, child: child),
    );
  }
}
