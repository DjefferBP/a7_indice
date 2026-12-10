import 'package:material_ui/material_ui.dart';

import '../state/escopo.dart';
import '../utils/formatadores.dart';
import '../utils/tema.dart';
import '../widgets/cabecalho.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/linha_informacao.dart';

class ConfiguracoesTela extends StatelessWidget {
  const ConfiguracoesTela({super.key});

  Future<void> _confirmar(
    BuildContext context, {
    required String titulo,
    required String mensagem,
    required Future<void> Function() acao,
  }) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(mensagem, style: const TextStyle(fontSize: 18)),
        actions: [
          TextButton(
            key: const Key('botao_cancelar'),
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            key: const Key('botao_confirmar'),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    if (confirmado ?? false) await acao();
  }

  @override
  Widget build(BuildContext context) {
    final estado = Escopo.observar(context);
    final cache = estado.cache;
    return Scaffold(
      appBar: const Cabecalho(titulo: 'Configurações'),
      body: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          Cartao(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _TituloSecao('Conectividade e dados'),
                const SizedBox(height: 8),
                LinhaInformacao(
                  key: const Key('info_situacao'),
                  rotulo: 'Situação',
                  valor: estado.conexao?.rotulo ?? 'Verificando...',
                ),
                LinhaInformacao(
                  key: const Key('info_fonte'),
                  rotulo: 'Fonte das categorias',
                  valor: estado.fonte?.rotulo ?? 'Carregando...',
                ),
                LinhaInformacao(
                  key: const Key('info_quantidade'),
                  rotulo: 'Quantidade de categorias',
                  valor: '${estado.categorias.length}',
                ),
                LinhaInformacao(
                  key: const Key('info_cache'),
                  rotulo: 'Data e hora do cache',
                  valor: cache == null
                      ? 'Sem cache'
                      : formatarDataHora(cache.salvoEm),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('botao_testar_conexao'),
                        onPressed: estado.testandoConexao
                            ? null
                            : estado.testarConexao,
                        icon: const Icone('wifi', tamanho: 20),
                        label: const Text('Testar conexão'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('botao_atualizar_categorias'),
                        onPressed: estado.atualizandoCategorias
                            ? null
                            : estado.atualizarCategorias,
                        icon: const Icone('sincronizar', tamanho: 20),
                        label: const Text('Atualizar categorias'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Cartao(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _TituloSecao('Dados'),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  key: const Key('botao_carregar_exemplo'),
                  onPressed: () => _confirmar(
                    context,
                    titulo: 'Carregar dados de exemplo?',
                    mensagem: 'As transações atuais serão substituídas pelas 4 transações de exemplo.',
                    acao: estado.carregarExemplo,
                  ),
                  icon: const Icone('lista', tamanho: 20),
                  label: const Text('Carregar dados de exemplo'),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  key: const Key('botao_restaurar'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Cores.vermelho,
                    side: const BorderSide(color: Cores.vermelho),
                  ),
                  onPressed: () => _confirmar(
                    context,
                    titulo: 'Restaurar dados?',
                    mensagem:
                        'Transações, comprovantes e cache serão apagados.',
                    acao: estado.restaurar,
                  ),
                  icon: const Icone('restaurar', tamanho: 20),
                  label: const Text('Restaurar dados'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TituloSecao extends StatelessWidget {
  const _TituloSecao(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
  );
}
