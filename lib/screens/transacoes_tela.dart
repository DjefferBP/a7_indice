import 'package:material_ui/material_ui.dart';

import '../models/filtro_transacoes.dart';
import '../models/modelos.dart';
import '../state/escopo.dart';
import '../utils/tema.dart';
import '../widgets/cabecalho.dart';
import '../widgets/campos.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/item_transacao.dart';
import 'detalhe_tela.dart';

class TransacoesTela extends StatefulWidget {
  const TransacoesTela({super.key, required this.aoVoltar});

  final VoidCallback aoVoltar;

  @override
  State<TransacoesTela> createState() => _TransacoesTelaState();
}

class _TransacoesTelaState extends State<TransacoesTela> {
  FiltroTransacoes _filtro = const FiltroTransacoes();

  void _filtrar(FiltroTransacoes filtro) => setState(() => _filtro = filtro);

  void _abrirDetalhe(Transacao transacao) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetalheTela(transacao: transacao),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final estado = Escopo.observar(context);
    final resultados = estado.filtrar(_filtro);
    return Scaffold(
      appBar: Cabecalho(titulo: 'Transações', aoVoltar: widget.aoVoltar),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(32, 32, 32, 20),
            sliver: SliverToBoxAdapter(
              child: _PainelFiltros(
                filtro: _filtro,
                categorias: estado.categoriasParaFiltro,
                quantidade: resultados.length,
                aoFiltrar: _filtrar,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
            sliver: resultados.isEmpty
                ? const SliverToBoxAdapter(child: _EstadoVazio())
                : SliverList.builder(
                    itemCount: resultados.length,
                    itemBuilder: (_, indice) {
                      final transacao = resultados[indice];
                      return ItemTransacao(
                        key: ValueKey(transacao.id),
                        transacao: transacao,
                        aoTocar: () => _abrirDetalhe(transacao),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _PainelFiltros extends StatelessWidget {
  const _PainelFiltros({
    required this.filtro,
    required this.categorias,
    required this.quantidade,
    required this.aoFiltrar,
  });

  static const _rotulosTipo = {
    null: 'Todas',
    TipoTransacao.receita: 'Receitas',
    TipoTransacao.despesa: 'Despesas',
  };

  final FiltroTransacoes filtro;
  final List<Categoria> categorias;
  final int quantidade;
  final ValueChanged<FiltroTransacoes> aoFiltrar;

  @override
  Widget build(BuildContext context) {
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Campo(
            rotulo: 'Tipo',
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<TipoTransacao?>(
                key: const Key('filtro_tipo'),
                showSelectedIcon: false,
                style: SegmentedButton.styleFrom(
                  minimumSize: const Size(64, 52),
                  selectedBackgroundColor: Cores.azul,
                  selectedForegroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                segments: [
                  for (final opcao in _rotulosTipo.entries)
                    ButtonSegment(value: opcao.key, label: Text(opcao.value)),
                ],
                selected: {filtro.tipo},
                onSelectionChanged: (selecao) =>
                    aoFiltrar(filtro.comTipo(selecao.single)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Campo(
            rotulo: 'Categoria',
            child: SeletorCategoria(
              key: const Key('filtro_categoria'),
              categorias: categorias,
              selecionadaId: filtro.categoriaId,
              rotuloVazio: 'Todas',
              aoMudar: (id) => aoFiltrar(filtro.comCategoria(id)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Campo(
                  rotulo: 'Data inicial',
                  child: SeletorData(
                    key: const Key('filtro_data_inicial'),
                    data: filtro.dataInicial,
                    aoMudar: (data) => aoFiltrar(filtro.comDataInicial(data)),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Campo(
                  rotulo: 'Data final',
                  child: SeletorData(
                    key: const Key('filtro_data_final'),
                    data: filtro.dataFinal,
                    aoMudar: (data) => aoFiltrar(filtro.comDataFinal(data)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  quantidade == 1 ? '1 resultado' : '$quantidade resultados',
                  key: const Key('quantidade_resultados'),
                  style: const TextStyle(
                    color: Cores.textoSecundario,
                    fontSize: 17,
                  ),
                ),
              ),
              TextButton(
                key: const Key('botao_limpar_filtros'),
                onPressed: () => aoFiltrar(const FiltroTransacoes()),
                child: const Text('Limpar filtros'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EstadoVazio extends StatelessWidget {
  const _EstadoVazio();

  @override
  Widget build(BuildContext context) {
    return const Cartao(
      espacamento: EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icone('filtro', tamanho: 40, cor: Cores.textoSecundario),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: Text(
              'Nenhuma transação encontrada',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Cores.textoSecundario,
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
