import '../models/modelos.dart';

String formatarMoeda(int centavos) {
  final absoluto = centavos.abs();
  final reais = (absoluto ~/ 100).toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => '.',
  );
  final decimais = (absoluto % 100).toString().padLeft(2, '0');
  return '${centavos < 0 ? '- ' : ''}R\$ $reais,$decimais';
}

String formatarValorComSinal(Transacao transacao) {
  final sinal = transacao.tipo == TipoTransacao.receita ? '+' : '-';
  return '$sinal ${formatarMoeda(transacao.valorCentavos)}';
}

String formatarData(DateTime data) =>
    '${_doisDigitos(data.day)}/${_doisDigitos(data.month)}/${data.year}';

String formatarDataHora(DateTime data) =>
    '${formatarData(data)} ${_doisDigitos(data.hour)}:${_doisDigitos(data.minute)}';

String formatarTamanho(int bytes) => bytes >= 1024 * 1024
    ? '${(bytes / (1024 * 1024)).toStringAsFixed(1).replaceAll('.', ',')} MB'
    : '${(bytes / 1024).ceil()} KB';

String _doisDigitos(int numero) => numero.toString().padLeft(2, '0');
