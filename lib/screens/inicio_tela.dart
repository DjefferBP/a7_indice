import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../state/escopo.dart';
import '../utils/formatadores.dart';
import '../utils/tema.dart';
import '../widgets/cabecalho.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/icone_tipo.dart';
import '../widgets/indicador_conexao.dart';
import '../widgets/item_transacao.dart';
import 'detalhe_tela.dart';
import 'nova_transacao_tela.dart';

class InicioTela extends StatefulWidget {
  const InicioTela({super.key, required this.aoVerTodas});

  final VoidCallback aoVerTodas;

  @override
  State<InicioTela> createState() => _InicioTelaState();
}

class _InicioTelaState extends State<InicioTela> {
  static const _quantidadeRecentes = 5;

  bool _saldoVisivel = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Escopo.ler(context)
        ..testarConexao()
        ..avisarCargaInicial();
    });
  }

  Future<void> _abrir(Widget tela) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => tela));
    if (mounted) await Escopo.ler(context).testarConexao();
  }

  @override
  Widget build(BuildContext context) {
    final estado = Escopo.observar(context);
    final recentes = estado.transacoes.take(_quantidadeRecentes);
    return Scaffold(
      appBar: Cabecalho(
        titulo: 'Olá, Alex!',
        acoes: [IndicadorConexao(conexao: estado.conexao, fonte: estado.fonte)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(32),
        children: [
          _CartaoSaldo(
            saldo: estado.saldo,
            visivel: _saldoVisivel,
            aoAlternar: () => setState(() => _saldoVisivel = !_saldoVisivel),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _CartaoTotal(
                  key: const Key('total_receitas'),
                  titulo: 'Receitas',
                  icone: 'receita',
                  valor: estado.totalReceitas,
                  cor: corDoTipo(TipoTransacao.receita),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _CartaoTotal(
                  key: const Key('total_despesas'),
                  titulo: 'Despesas',
                  icone: 'despesa',
                  valor: estado.totalDespesas,
                  cor: corDoTipo(TipoTransacao.despesa),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            key: const Key('botao_nova_transacao'),
            onPressed: () => _abrir(const NovaTransacaoTela()),
            icon: const Icone('moeda'),
            label: const Text('Nova transação'),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Últimas transações',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                key: const Key('botao_ver_todas'),
                onPressed: widget.aoVerTodas,
                child: const Text('Ver todas'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (recentes.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Text(
                'Nenhuma transação registrada',
                textAlign: TextAlign.center,
                style: TextStyle(color: Cores.textoSecundario, fontSize: 18),
              ),
            ),
          for (final transacao in recentes)
            ItemTransacao(
              key: ValueKey(transacao.id),
              transacao: transacao,
              aoTocar: () => _abrir(DetalheTela(transacao: transacao)),
            ),
        ],
      ),
    );
  }
}

class _CartaoSaldo extends StatelessWidget {
  const _CartaoSaldo({
    required this.saldo,
    required this.visivel,
    required this.aoAlternar,
  });

  final int saldo;
  final bool visivel;
  final VoidCallback aoAlternar;

  @override
  Widget build(BuildContext context) {
    final negativo = visivel && saldo < 0;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Cores.azulEscuro,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Saldo atual',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: negativo
                      ? const EdgeInsets.symmetric(horizontal: 16)
                      : EdgeInsets.zero,
                  decoration: BoxDecoration(
                    color: negativo ? Colors.white : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    visivel ? formatarMoeda(saldo) : 'R\$ ••••••',
                    key: const Key('saldo'),
                    style: TextStyle(
                      color: negativo ? Cores.vermelho : Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            key: const Key('botao_saldo'),
            tooltip: visivel ? 'Ocultar saldo' : 'Revelar saldo',
            onPressed: aoAlternar,
            icon: Icone(
              visivel ? 'olho' : 'olho_fechado',
              tamanho: 30,
              cor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartaoTotal extends StatelessWidget {
  const _CartaoTotal({
    super.key,
    required this.titulo,
    required this.icone,
    required this.valor,
    required this.cor,
  });

  final String titulo;
  final String icone;
  final int valor;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icone(icone, cor: cor),
              const SizedBox(width: 8),
              Text(
                titulo,
                style: const TextStyle(
                  color: Cores.textoSecundario,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            formatarMoeda(valor),
            style: TextStyle(
              color: cor,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
