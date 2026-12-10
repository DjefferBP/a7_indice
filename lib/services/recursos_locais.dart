import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/modelos.dart';

const _pastaDados = 'assets/data';

const _categoriasExemplo = {
  'salario': Categoria(
    id: 'salario',
    nome: 'Salário',
    tipo: TipoTransacao.receita,
  ),
  'alimentacao': Categoria(
    id: 'alimentacao',
    nome: 'Alimentação',
    tipo: TipoTransacao.despesa,
  ),
  'transporte': Categoria(
    id: 'transporte',
    nome: 'Transporte',
    tipo: TipoTransacao.despesa,
  ),
};

Future<List<Categoria>> carregarCategoriasLocais() async {
  final texto = await rootBundle.loadString(
    '$_pastaDados/categorias_local.json',
  );
  return Categoria.listaDeJson(jsonDecode(texto));
}

Future<List<Transacao>> carregarTransacoesExemplo() async {
  final texto = await rootBundle.loadString(
    '$_pastaDados/transacoes_exemplo.json',
  );
  final json = jsonDecode(texto) as Map<String, dynamic>;
  final itens = (json['transacoes'] as List<dynamic>)
      .cast<Map<String, dynamic>>();
  return [for (final item in itens) await _lerTransacao(item)];
}

Future<Transacao> _lerTransacao(Map<String, dynamic> json) async => Transacao(
  id: json['id'] as int,
  tipo: TipoTransacao.values.byName(json['tipo'] as String),
  descricao: json['descricao'] as String,
  valorCentavos: json['valor_centavos'] as int,
  categoria: _categoriasExemplo[json['categoria']]!,
  data: DateTime.parse(json['data'] as String),
  recorrente: json['recorrente'] as bool,
  comprovante: await _lerComprovante(json['comprovante'] as String?),
);

Future<Comprovante?> _lerComprovante(String? caminho) async {
  if (caminho == null) return null;
  final dados = await rootBundle.load('$_pastaDados/$caminho');
  return Comprovante(
    nome: caminho.split('/').last,
    bytes: dados.buffer.asUint8List(dados.offsetInBytes, dados.lengthInBytes),
  );
}
