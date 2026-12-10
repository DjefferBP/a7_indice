import 'package:flutter/foundation.dart';

import '../models/filtro_transacoes.dart';
import '../models/modelos.dart';
import '../services/api_finguard.dart';
import '../services/recursos_locais.dart';
import '../services/seletor_imagem.dart';
import 'toast_controlador.dart';

class AppEstado extends ChangeNotifier {
  AppEstado({
    required this.api,
    required this.seletorImagem,
    required this.toast,
  });

  final ApiFinGuard api;
  final SeletorImagem seletorImagem;
  final ToastControlador toast;

  List<Transacao> _transacoes = const [];
  List<Categoria> _categorias = const [];
  CacheCategorias? _cache;
  FonteCategorias? _fonte;
  Conexao? _conexao;
  Future<void>? _cargaInicial;
  int _ultimoTeste = 0;
  bool _testandoConexao = false;
  bool _atualizandoCategorias = false;
  bool _descartado = false;

  List<Transacao> get transacoes => _transacoes;
  List<Categoria> get categorias => _categorias;
  CacheCategorias? get cache => _cache;
  FonteCategorias? get fonte => _fonte;
  Conexao? get conexao => _conexao;
  bool get testandoConexao => _testandoConexao;
  bool get atualizandoCategorias => _atualizandoCategorias;

  int get totalReceitas => _somar(TipoTransacao.receita);
  int get totalDespesas => _somar(TipoTransacao.despesa);
  int get saldo => totalReceitas - totalDespesas;

  List<Categoria> categoriasDoTipo(TipoTransacao? tipo) =>
      _categorias.where((categoria) => categoria.tipo == tipo).toList();

  List<Categoria> get categoriasParaFiltro => {
    for (final categoria in _categorias) categoria.id: categoria,
    for (final transacao in _transacoes)
      transacao.categoria.id: transacao.categoria,
  }.values.toList();

  List<Transacao> filtrar(FiltroTransacoes filtro) =>
      _transacoes.where(filtro.aceita).toList();

  void iniciar() {
    _cargaInicial = _carregarCategorias();
  }

  Future<void> avisarCargaInicial() async {
    final carga = _cargaInicial;
    if (carga == null) return;
    _cargaInicial = null;
    await carga;
    if (_fonte != FonteCategorias.api) _avisarFonte();
  }

  Future<void> testarConexao() async {
    final teste = ++_ultimoTeste;
    _testandoConexao = true;
    _notificar();
    final online = await api.estaOnline();
    if (teste != _ultimoTeste) return;
    _conexao = online ? Conexao.online : Conexao.offline;
    _testandoConexao = false;
    _notificar();
  }

  Future<void> atualizarCategorias() async {
    if (_atualizandoCategorias) return;
    _atualizandoCategorias = true;
    _notificar();
    await Future.wait([testarConexao(), _carregarCategorias()]);
    _atualizandoCategorias = false;
    _notificar();
    _avisarFonte();
  }

  void salvarTransacao({
    required TipoTransacao tipo,
    required String descricao,
    required int valorCentavos,
    required Categoria categoria,
    required DateTime data,
    required bool recorrente,
    Comprovante? comprovante,
  }) {
    final maiorId = _transacoes.fold(
      0,
      (maior, item) => item.id > maior ? item.id : maior,
    );
    _definirTransacoes([
      ..._transacoes,
      Transacao(
        id: maiorId + 1,
        tipo: tipo,
        descricao: descricao,
        valorCentavos: valorCentavos,
        categoria: categoria,
        data: data,
        recorrente: recorrente,
        comprovante: comprovante,
      ),
    ]);
    toast.mostrar('Transação salva');
  }

  Future<void> carregarExemplo() async {
    final exemplo = await carregarTransacoesExemplo();
    if (_descartado) return;
    _definirTransacoes(exemplo);
    toast.mostrar('Dados de exemplo carregados');
  }

  Future<void> restaurar() async {
    final locais = await carregarCategoriasLocais();
    if (_descartado) return;
    _cache = null;
    if (_fonte == FonteCategorias.cache) {
      _categorias = locais;
      _fonte = FonteCategorias.local;
    }
    _definirTransacoes(const []);
    toast.mostrar('Dados restaurados');
  }

  Future<void> _carregarCategorias() async {
    final daApi = await api.buscarCategorias();
    if (daApi != null) {
      _cache = CacheCategorias(categorias: daApi, salvoEm: DateTime.now());
      _categorias = daApi;
      _fonte = FonteCategorias.api;
    } else if (_cache case final salvo?) {
      _categorias = salvo.categorias;
      _fonte = FonteCategorias.cache;
    } else {
      _categorias = await carregarCategoriasLocais();
      _fonte = FonteCategorias.local;
    }
    _notificar();
  }

  void _avisarFonte() {
    if (_descartado) return;
    toast.mostrar(switch (_fonte!) {
      FonteCategorias.api => 'Categorias atualizadas',
      FonteCategorias.cache => 'Sem conexão. Usando categorias em cache.',
      FonteCategorias.local => 'Sem conexão. Usando categorias locais.',
    });
  }

  void _definirTransacoes(List<Transacao> novas) {
    _transacoes = List.unmodifiable(
      [...novas]..sort((a, b) {
        final porData = b.data.compareTo(a.data);
        return porData != 0 ? porData : b.id.compareTo(a.id);
      }),
    );
    _notificar();
  }

  int _somar(TipoTransacao tipo) => _transacoes
      .where((transacao) => transacao.tipo == tipo)
      .fold(0, (soma, transacao) => soma + transacao.valorCentavos);

  void _notificar() {
    if (!_descartado) notifyListeners();
  }

  @override
  void dispose() {
    _descartado = true;
    super.dispose();
  }
}
