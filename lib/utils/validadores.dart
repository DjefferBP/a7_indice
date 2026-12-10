import 'dart:typed_data';

import '../models/modelos.dart';

const limiteComprovanteBytes = 5 * 1024 * 1024;

const mensagemTipo = 'Selecione o tipo.';
const mensagemDescricao =
    'Descrição deve ter de 3 a 40 caracteres, sem símbolos.';
const mensagemValorFormato = 'Valor inválido: use até duas casas decimais.';
const mensagemValorFaixa = 'Valor fora da faixa permitida (0,01 a 100.000,00).';
const mensagemCategoria = 'Selecione a categoria.';
const mensagemData = 'Data fora do período permitido.';
const mensagemComprovanteAusente = 'Anexe o comprovante.';
const mensagemComprovanteInvalido = 'Use JPG ou PNG de até 5 MB.';

final _regexDescricao = RegExp(r'^[\p{L}0-9 -]{3,40}$', unicode: true);
final _regexValor = RegExp(r'^\d{1,6}([.,]\d{1,2})?$');
final _dataMinima = DateTime(2026);

const _valorMinimoCentavos = 1;
const _valorMaximoCentavos = 10000000;
const _assinaturaJpg = [0xFF, 0xD8, 0xFF];
const _assinaturaPng = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];

String? validarTipo(TipoTransacao? tipo) => tipo == null ? mensagemTipo : null;

String? validarDescricao(String texto) =>
    _regexDescricao.hasMatch(texto.trim()) ? null : mensagemDescricao;

String? validarValor(String texto) {
  if (!_regexValor.hasMatch(texto)) return mensagemValorFormato;
  final centavos = converterParaCentavos(texto);
  final naFaixa =
      centavos >= _valorMinimoCentavos && centavos <= _valorMaximoCentavos;
  return naFaixa ? null : mensagemValorFaixa;
}

int converterParaCentavos(String texto) {
  final partes = texto.split(RegExp('[.,]'));
  final decimais = partes.length > 1 ? partes[1].padRight(2, '0') : '00';
  return int.parse(partes[0]) * 100 + int.parse(decimais);
}

String? validarCategoria(Categoria? categoria) =>
    categoria == null ? mensagemCategoria : null;

String? validarData(DateTime? data, DateTime agora) {
  if (data == null) return mensagemData;
  final hoje = DateTime(agora.year, agora.month, agora.day);
  final permitida = !data.isBefore(_dataMinima) && !data.isAfter(hoje);
  return permitida ? null : mensagemData;
}

String? validarComprovante({
  required bool anexar,
  required Comprovante? comprovante,
}) {
  if (!anexar) return null;
  if (comprovante == null) return mensagemComprovanteAusente;
  return imagemAceita(comprovante.bytes) ? null : mensagemComprovanteInvalido;
}

bool imagemAceita(Uint8List bytes) =>
    bytes.length <= limiteComprovanteBytes &&
    (_comecaCom(bytes, _assinaturaJpg) || _comecaCom(bytes, _assinaturaPng));

bool _comecaCom(Uint8List bytes, List<int> assinatura) {
  if (bytes.length < assinatura.length) return false;
  for (var i = 0; i < assinatura.length; i++) {
    if (bytes[i] != assinatura[i]) return false;
  }
  return true;
}
