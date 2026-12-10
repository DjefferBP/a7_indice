import 'modelos.dart';

class FiltroTransacoes {
  const FiltroTransacoes({
    this.tipo,
    this.categoriaId,
    this.dataInicial,
    this.dataFinal,
  });

  final TipoTransacao? tipo;
  final String? categoriaId;
  final DateTime? dataInicial;
  final DateTime? dataFinal;

  FiltroTransacoes comTipo(TipoTransacao? novo) => FiltroTransacoes(
    tipo: novo,
    categoriaId: categoriaId,
    dataInicial: dataInicial,
    dataFinal: dataFinal,
  );

  FiltroTransacoes comCategoria(String? nova) => FiltroTransacoes(
    tipo: tipo,
    categoriaId: nova,
    dataInicial: dataInicial,
    dataFinal: dataFinal,
  );

  FiltroTransacoes comDataInicial(DateTime nova) => FiltroTransacoes(
    tipo: tipo,
    categoriaId: categoriaId,
    dataInicial: nova,
    dataFinal: dataFinal,
  );

  FiltroTransacoes comDataFinal(DateTime nova) => FiltroTransacoes(
    tipo: tipo,
    categoriaId: categoriaId,
    dataInicial: dataInicial,
    dataFinal: nova,
  );

  bool aceita(Transacao transacao) =>
      (tipo == null || transacao.tipo == tipo) &&
      (categoriaId == null || transacao.categoria.id == categoriaId) &&
      (dataInicial == null || !transacao.data.isBefore(dataInicial!)) &&
      (dataFinal == null || !transacao.data.isAfter(dataFinal!));
}
