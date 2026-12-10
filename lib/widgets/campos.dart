import 'package:material_ui/material_ui.dart';

import '../models/modelos.dart';
import '../utils/formatadores.dart';
import '../utils/tema.dart';
import 'icone.dart';

class Campo extends StatelessWidget {
  const Campo({
    super.key,
    required this.rotulo,
    required this.child,
    this.erro,
  });

  final String rotulo;
  final Widget child;
  final String? erro;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          rotulo,
          style: const TextStyle(
            color: Cores.textoSecundario,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        child,
        if (erro != null) MensagemErro(erro!),
      ],
    );
  }
}

class MensagemErro extends StatelessWidget {
  const MensagemErro(this.mensagem, {super.key});

  final String mensagem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          const Icone('alerta', tamanho: 18, cor: Cores.vermelho),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              mensagem,
              style: const TextStyle(color: Cores.vermelho, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

InputDecoration decoracaoCampo({String? icone, bool comErro = false}) {
  OutlineInputBorder borda(Color cor, double largura) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: cor, width: largura),
  );
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    prefixIcon: icone == null
        ? null
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Icone(icone, tamanho: 22, cor: Cores.textoSecundario),
          ),
    prefixIconConstraints: const BoxConstraints(minHeight: 24),
    enabledBorder: borda(comErro ? Cores.vermelho : Cores.borda, 1.5),
    focusedBorder: borda(comErro ? Cores.vermelho : Cores.azul, 2),
  );
}

class SeletorCategoria extends StatelessWidget {
  const SeletorCategoria({
    super.key,
    required this.categorias,
    required this.selecionadaId,
    required this.aoMudar,
    this.rotuloVazio,
    this.dica = '',
    this.comErro = false,
  });

  final List<Categoria> categorias;
  final String? selecionadaId;
  final ValueChanged<String?> aoMudar;
  final String? rotuloVazio;
  final String dica;
  final bool comErro;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: decoracaoCampo(icone: 'categoria', comErro: comErro),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String?>(
          isExpanded: true,
          isDense: true,
          value: selecionadaId,
          hint: Text(dica),
          disabledHint: Text(dica),
          style: const TextStyle(fontSize: 18, color: Cores.texto),
          items: [
            if (rotuloVazio != null)
              DropdownMenuItem(value: null, child: Text(rotuloVazio!)),
            for (final categoria in categorias)
              DropdownMenuItem(
                value: categoria.id,
                child: Text(categoria.nome, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: aoMudar,
        ),
      ),
    );
  }
}

class SeletorData extends StatelessWidget {
  const SeletorData({
    super.key,
    required this.data,
    required this.aoMudar,
    this.comErro = false,
  });

  final DateTime? data;
  final ValueChanged<DateTime> aoMudar;
  final bool comErro;

  Future<void> _abrir(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final escolhida = await showDatePicker(
      context: context,
      initialDate: data ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
    );
    if (escolhida != null && context.mounted) aoMudar(escolhida);
  }

  @override
  Widget build(BuildContext context) {
    final escolhida = data;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _abrir(context),
      child: InputDecorator(
        decoration: decoracaoCampo(icone: 'calendario', comErro: comErro),
        child: Text(
          escolhida == null ? 'dd/mm/aaaa' : formatarData(escolhida),
          style: TextStyle(
            fontSize: 18,
            color: escolhida == null ? Cores.textoSecundario : Cores.texto,
          ),
        ),
      ),
    );
  }
}
