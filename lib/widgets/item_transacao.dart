import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../utils/formatadores.dart';
import '../utils/tema.dart';
import 'cartao.dart';
import 'icone.dart';
import 'icone_tipo.dart';

class ItemTransacao extends StatelessWidget {
  const ItemTransacao({
    super.key,
    required this.transacao,
    required this.aoTocar,
  });

  final Transacao transacao;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Cartao(
        espacamento: EdgeInsets.zero,
        child: InkWell(
          onTap: aoTocar,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                IconeTipo(transacao.tipo),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transacao.descricao,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${transacao.categoria.nome} · ${formatarData(transacao.data)}',
                        style: const TextStyle(color: Cores.textoSecundario),
                      ),
                    ],
                  ),
                ),
                if (transacao.comprovante != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Semantics(
                      label: 'Com comprovante',
                      child: const Icone(
                        'anexo',
                        key: Key('icone_anexo'),
                        tamanho: 22,
                        cor: Cores.textoSecundario,
                      ),
                    ),
                  ),
                Text(
                  formatarValorComSinal(transacao),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: corDoTipo(transacao.tipo),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
