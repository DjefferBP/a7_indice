import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../utils/formatadores.dart';
import '../widgets/cabecalho.dart';
import '../widgets/cartao.dart';
import '../widgets/icone_tipo.dart';
import '../widgets/linha_informacao.dart';

class DetalheTela extends StatelessWidget {
  const DetalheTela({super.key, required this.transacao});

  final Transacao transacao;

  @override
  Widget build(BuildContext context) {
    final comprovante = transacao.comprovante;
    return Scaffold(
      appBar: Cabecalho(
        titulo: 'Detalhe da transação',
        aoVoltar: () => Navigator.of(context).maybePop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Cartao(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconeTipo(transacao.tipo),
              ),
              const SizedBox(height: 12),
              LinhaInformacao(rotulo: 'Tipo', valor: transacao.tipo.rotulo),
              LinhaInformacao(rotulo: 'Descrição', valor: transacao.descricao),
              LinhaInformacao(
                rotulo: 'Valor',
                valor: formatarValorComSinal(transacao),
                cor: corDoTipo(transacao.tipo),
              ),
              LinhaInformacao(
                rotulo: 'Categoria',
                valor: transacao.categoria.nome,
              ),
              LinhaInformacao(
                rotulo: 'Data',
                valor: formatarData(transacao.data),
              ),
              LinhaInformacao(
                key: const Key('detalhe_recorrente'),
                rotulo: 'Recorrente',
                valor: transacao.recorrente ? 'Sim' : 'Não',
              ),
              if (comprovante != null) ...[
                LinhaInformacao(rotulo: 'Comprovante', valor: comprovante.nome),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 400),
                  child: Image.memory(
                    comprovante.bytes,
                    key: const Key('imagem_comprovante'),
                    fit: BoxFit.contain,
                    cacheWidth: 1200,
                    semanticLabel: 'Imagem do comprovante',
                    errorBuilder: (_, _, _) => const Text(
                      'Não foi possível exibir a imagem.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
