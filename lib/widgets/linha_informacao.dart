import 'package:material_ui/material_ui.dart';

import '../utils/tema.dart';

class LinhaInformacao extends StatelessWidget {
  const LinhaInformacao({
    super.key,
    required this.rotulo,
    required this.valor,
    this.cor = Cores.texto,
  });

  final String rotulo;
  final String valor;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          Text(
            rotulo,
            style: const TextStyle(color: Cores.textoSecundario, fontSize: 18),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: cor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
