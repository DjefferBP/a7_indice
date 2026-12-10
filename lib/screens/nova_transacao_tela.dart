import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../state/escopo.dart';
import '../utils/formatadores.dart';
import '../utils/tema.dart';
import '../utils/validadores.dart';
import '../widgets/cabecalho.dart';
import '../widgets/campos.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';

enum _Entrada { tipo, descricao, valor, categoria, data, comprovante }

class NovaTransacaoTela extends StatefulWidget {
  const NovaTransacaoTela({super.key});

  @override
  State<NovaTransacaoTela> createState() => _NovaTransacaoTelaState();
}

class _NovaTransacaoTelaState extends State<NovaTransacaoTela> {
  final _descricao = TextEditingController();
  final _valor = TextEditingController();

  TipoTransacao? _tipo;
  String? _categoriaId;
  DateTime? _data;
  Comprovante? _comprovante;
  bool _recorrente = false;
  bool _anexar = false;
  bool _escolhendoImagem = false;
  bool _salva = false;
  Map<_Entrada, String?> _erros = {};

  Categoria? get _categoria =>
      Escopo.ler(context)
          .categoriasDoTipo(_tipo)
          .where((categoria) => categoria.id == _categoriaId)
          .firstOrNull;

  @override
  void dispose() {
    _descricao.dispose();
    _valor.dispose();
    super.dispose();
  }

  void _alterar(_Entrada entrada, [VoidCallback? mudanca]) {
    setState(() {
      mudanca?.call();
      _erros.remove(entrada);
    });
  }

  void _mudarTipo(TipoTransacao? tipo) {
    _alterar(_Entrada.tipo, () {
      _tipo = tipo;
      _categoriaId = null;
    });
  }

  void _mudarAnexar(bool? anexar) {
    _alterar(_Entrada.comprovante, () {
      _anexar = anexar!;
      _comprovante = null;
    });
  }

  Future<void> _escolherImagem() async {
    if (_escolhendoImagem) return;
    _escolhendoImagem = true;
    final escolhido = await Escopo.ler(context).seletorImagem.escolher();
    _escolhendoImagem = false;
    if (escolhido == null || !mounted || !_anexar) return;
    _alterar(_Entrada.comprovante, () => _comprovante = escolhido);
  }

  void _salvar() {
    if (_salva) return;
    final categoria = _categoria;
    final erros = {
      _Entrada.tipo: validarTipo(_tipo),
      _Entrada.descricao: validarDescricao(_descricao.text),
      _Entrada.valor: validarValor(_valor.text),
      _Entrada.categoria: validarCategoria(categoria),
      _Entrada.data: validarData(_data, DateTime.now()),
      _Entrada.comprovante: validarComprovante(
        anexar: _anexar,
        comprovante: _comprovante,
      ),
    };
    if (erros.values.any((erro) => erro != null)) {
      setState(() => _erros = erros);
      return;
    }
    _salva = true;
    Escopo.ler(context).salvarTransacao(
      tipo: _tipo!,
      descricao: _descricao.text.trim(),
      valorCentavos: converterParaCentavos(_valor.text),
      categoria: categoria!,
      data: _data!,
      recorrente: _recorrente,
      comprovante: _comprovante,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final categorias = Escopo.observar(context).categoriasDoTipo(_tipo);
    const espaco = SizedBox(height: 18);
    return Scaffold(
      appBar: Cabecalho(
        titulo: 'Nova transação',
        aoVoltar: () => Navigator.of(context).maybePop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Cartao(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Campo(
                key: const Key('grupo_tipo'),
                rotulo: 'Tipo',
                erro: _erros[_Entrada.tipo],
                child: RadioGroup<TipoTransacao>(
                  groupValue: _tipo,
                  onChanged: _mudarTipo,
                  child: Row(
                    children: [
                      for (final tipo in TipoTransacao.values)
                        Expanded(
                          child: RadioListTile<TipoTransacao>(
                            key: Key('tipo_${tipo.name}'),
                            value: tipo,
                            contentPadding: EdgeInsets.zero,
                            title: Text(tipo.rotulo),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              espaco,
              Campo(
                key: const Key('grupo_descricao'),
                rotulo: 'Descrição',
                erro: _erros[_Entrada.descricao],
                child: TextField(
                  key: const Key('campo_descricao'),
                  controller: _descricao,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  style: const TextStyle(fontSize: 18),
                  decoration: decoracaoCampo(
                    comErro: _erros[_Entrada.descricao] != null,
                  ),
                  onChanged: (_) => _alterar(_Entrada.descricao),
                ),
              ),
              espaco,
              Campo(
                key: const Key('grupo_valor'),
                rotulo: 'Valor (R\$)',
                erro: _erros[_Entrada.valor],
                child: TextField(
                  key: const Key('campo_valor'),
                  controller: _valor,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: const TextStyle(fontSize: 18),
                  decoration: decoracaoCampo(
                    icone: 'moeda',
                    comErro: _erros[_Entrada.valor] != null,
                  ),
                  onChanged: (_) => _alterar(_Entrada.valor),
                ),
              ),
              espaco,
              Campo(
                key: const Key('grupo_categoria'),
                rotulo: 'Categoria',
                erro: _erros[_Entrada.categoria],
                child: SeletorCategoria(
                  key: const Key('campo_categoria'),
                  categorias: categorias,
                  selecionadaId: _categoria?.id,
                  dica: _tipo == null
                      ? 'Escolha o tipo primeiro'
                      : 'Escolha a categoria',
                  comErro: _erros[_Entrada.categoria] != null,
                  aoMudar: (id) =>
                      _alterar(_Entrada.categoria, () => _categoriaId = id),
                ),
              ),
              espaco,
              Campo(
                key: const Key('grupo_data'),
                rotulo: 'Data',
                erro: _erros[_Entrada.data],
                child: SeletorData(
                  key: const Key('campo_data'),
                  data: _data,
                  comErro: _erros[_Entrada.data] != null,
                  aoMudar: (data) =>
                      _alterar(_Entrada.data, () => _data = data),
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                key: const Key('campo_recorrente'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text('Recorrente mensal'),
                value: _recorrente,
                onChanged: (valor) => setState(() => _recorrente = valor!),
              ),
              CheckboxListTile(
                key: const Key('campo_anexar'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text('Anexar comprovante'),
                value: _anexar,
                onChanged: _mudarAnexar,
              ),
              if (_anexar)
                _AreaComprovante(
                  comprovante: _comprovante,
                  aoEscolher: _escolherImagem,
                  aoRemover: () =>
                      _alterar(_Entrada.comprovante, () => _comprovante = null),
                ),
              if (_erros[_Entrada.comprovante] case final erro?)
                MensagemErro(erro),
              const SizedBox(height: 24),
              FilledButton(
                key: const Key('botao_salvar'),
                onPressed: _salvar,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AreaComprovante extends StatelessWidget {
  const _AreaComprovante({
    required this.comprovante,
    required this.aoEscolher,
    required this.aoRemover,
  });

  final Comprovante? comprovante;
  final VoidCallback aoEscolher;
  final VoidCallback aoRemover;

  @override
  Widget build(BuildContext context) {
    final arquivo = comprovante;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Cores.azulClaro,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Cores.azulEscuro),
      ),
      child: Row(
        children: [
          if (arquivo != null) ...[
            _Miniatura(arquivo),
            const SizedBox(width: 20),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  arquivo?.nome ?? 'Nenhuma imagem escolhida',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  arquivo == null
                      ? 'JPG ou PNG de até 5 MB'
                      : formatarTamanho(arquivo.bytes.length),
                  style: const TextStyle(color: Cores.textoSecundario),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  key: const Key('botao_imagem'),
                  onPressed: aoEscolher,
                  icon: const Icone('imagem', tamanho: 20),
                  label: Text(
                    arquivo == null ? 'Escolher imagem' : 'Trocar imagem',
                  ),
                ),
              ],
            ),
          ),
          if (arquivo != null)
            IconButton(
              tooltip: 'Remover imagem',
              onPressed: aoRemover,
              icon: const Icone('fechar'),
            ),
        ],
      ),
    );
  }
}

class _Miniatura extends StatelessWidget {
  const _Miniatura(this.comprovante);

  final Comprovante comprovante;

  @override
  Widget build(BuildContext context) {
    const semImagem = Center(
      child: Icone('imagem', tamanho: 36, cor: Cores.textoSecundario),
    );
    return Container(
      width: 96,
      height: 120,
      color: Colors.white,
      child: imagemAceita(comprovante.bytes)
          ? Image.memory(
              comprovante.bytes,
              fit: BoxFit.cover,
              cacheWidth: 288,
              errorBuilder: (_, _, _) => semImagem,
            )
          : semImagem,
    );
  }
}
