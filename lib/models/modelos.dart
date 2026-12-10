import 'dart:typed_data';

enum TipoTransacao {
  receita('Receita'),
  despesa('Despesa');

  const TipoTransacao(this.rotulo);

  final String rotulo;
}

enum FonteCategorias {
  api('API'),
  cache('Cache'),
  local('Local');

  const FonteCategorias(this.rotulo);

  final String rotulo;
}

enum Conexao {
  online('Online'),
  offline('Offline');

  const Conexao(this.rotulo);

  final String rotulo;
}

class Categoria {
  const Categoria({required this.id, required this.nome, required this.tipo});

  factory Categoria.deJson(Map<String, dynamic> json) => Categoria(
    id: json['id'] as String,
    nome: json['nome'] as String,
    tipo: TipoTransacao.values.byName(json['tipo'] as String),
  );

  static List<Categoria> listaDeJson(Object? json) {
    final itens = (json as Map<String, dynamic>)['categorias'] as List<dynamic>;
    if (itens.isEmpty) {
      throw const FormatException('Lista de categorias vazia');
    }
    return List.unmodifiable(
      itens.map((item) => Categoria.deJson(item as Map<String, dynamic>)),
    );
  }

  final String id;
  final String nome;
  final TipoTransacao tipo;
}

class CacheCategorias {
  const CacheCategorias({required this.categorias, required this.salvoEm});

  final List<Categoria> categorias;
  final DateTime salvoEm;
}

class Comprovante {
  const Comprovante({required this.nome, required this.bytes});

  final String nome;
  final Uint8List bytes;
}

class Transacao {
  const Transacao({
    required this.id,
    required this.tipo,
    required this.descricao,
    required this.valorCentavos,
    required this.categoria,
    required this.data,
    required this.recorrente,
    this.comprovante,
  });

  final int id;
  final TipoTransacao tipo;
  final String descricao;
  final int valorCentavos;
  final Categoria categoria;
  final DateTime data;
  final bool recorrente;
  final Comprovante? comprovante;
}
