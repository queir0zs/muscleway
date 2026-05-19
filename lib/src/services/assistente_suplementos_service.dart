import 'package:app_muscley/src/models/produto_model.dart';

class AssistenteSuplementosService {
  static String responder({
    required String pergunta,
    required List<ProdutoModel> produtos,
  }) {
    final texto = pergunta.toLowerCase();

    if (texto.trim().isEmpty) {
      return 'Me conte seu objetivo: ganhar massa, emagrecer, ter mais energia, recuperar melhor ou montar um kit Muscleway.';
    }

    final sugestoes = _filtrarProdutos(texto, produtos).take(3).toList();

    if (sugestoes.isEmpty) {
      return 'Não encontrei uma sugestão exata no catálogo. Tente me falar seu objetivo, por exemplo: "quero ganhar massa", "quero emagrecer" ou "preciso de energia para treino".';
    }

    final objetivo = _identificarObjetivo(texto);
    final buffer = StringBuffer()
      ..writeln('Para $objetivo, eu olharia estes produtos:')
      ..writeln();

    for (final produto in sugestoes) {
      buffer.writeln(
        '- ${produto.nome} (${_formatarPreco(produto.preco)}): ${produto.descricao}',
      );
    }

    buffer
      ..writeln()
      ..write(
        'Dica: confira a descrição e escolha de acordo com seu objetivo. Se tiver restrição médica, use orientação profissional.',
      );

    return buffer.toString();
  }

  static List<ProdutoModel> _filtrarProdutos(
    String texto,
    List<ProdutoModel> produtos,
  ) {
    if (_contem(texto, ['massa', 'hipertrofia', 'ganhar peso', 'peso'])) {
      return _porTermos(produtos, ['whey', 'protein', 'hipercalórico', 'kit']);
    }

    if (_contem(texto, ['emagrecer', 'emagrecimento', 'queima', 'gordura'])) {
      return _porTermos(produtos, ['thermo', 'carnitine', 'emagrecedor']);
    }

    if (_contem(texto, ['energia', 'foco', 'treino', 'pré treino'])) {
      return _porTermos(produtos, ['beta', 'pré-treino', 'performance']);
    }

    if (_contem(texto, ['recuperação', 'recuperar', 'dor', 'amino'])) {
      return _porTermos(produtos, ['bcaa', 'glutamine', 'creatine']);
    }

    if (_contem(texto, ['imunidade', 'vitamina', 'saúde'])) {
      return _porTermos(produtos, ['vit', 'imunidade']);
    }

    if (_contem(texto, ['kit', 'combo', 'conjunto'])) {
      return produtos
          .where((produto) => produto.categoria.toLowerCase().contains('kit'))
          .toList();
    }

    return produtos.where((produto) {
      final base = '${produto.nome} ${produto.descricao} ${produto.categoria}'
          .toLowerCase();
      return texto
          .split(' ')
          .where((palavra) => palavra.length > 3)
          .any(base.contains);
    }).toList();
  }

  static List<ProdutoModel> _porTermos(
    List<ProdutoModel> produtos,
    List<String> termos,
  ) {
    return produtos.where((produto) {
      final base = '${produto.nome} ${produto.descricao} ${produto.categoria}'
          .toLowerCase();
      return termos.any(base.contains);
    }).toList();
  }

  static String _identificarObjetivo(String texto) {
    if (_contem(texto, ['massa', 'hipertrofia', 'ganhar peso', 'peso'])) {
      return 'ganho de massa';
    }
    if (_contem(texto, ['emagrecer', 'emagrecimento', 'queima', 'gordura'])) {
      return 'emagrecimento';
    }
    if (_contem(texto, ['energia', 'foco', 'treino', 'pré treino'])) {
      return 'mais energia no treino';
    }
    if (_contem(texto, ['recuperação', 'recuperar', 'dor', 'amino'])) {
      return 'recuperação muscular';
    }
    if (_contem(texto, ['imunidade', 'vitamina', 'saúde'])) {
      return 'saúde e imunidade';
    }
    return 'seu objetivo';
  }

  static bool _contem(String texto, List<String> termos) {
    return termos.any(texto.contains);
  }

  static String _formatarPreco(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }
}
