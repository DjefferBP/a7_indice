import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../utils/tema.dart';
import 'icone.dart';

class IndicadorConexao extends StatelessWidget {
  const IndicadorConexao({
    super.key,
    required this.conexao,
    required this.fonte,
  });

  final Conexao? conexao;
  final FonteCategorias? fonte;

  @override
  Widget build(BuildContext context) {
    final online = conexao == Conexao.online;
    final cor = online ? Cores.verde : Cores.ambar;
    final pronto = conexao != null && fonte != null;
    return Container(
      key: const Key('indicador_conexao'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: online ? Cores.verdeClaro : Cores.ambarClaro,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icone(online ? 'wifi' : 'wifi_off', tamanho: 20, cor: cor),
          const SizedBox(width: 8),
          Text(
            pronto
                ? '${conexao!.rotulo} · Fonte: ${fonte!.rotulo}'
                : 'Verificando...',
            style: TextStyle(
              color: cor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
