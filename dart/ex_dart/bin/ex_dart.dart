void main() {
  //exemplosTipos();
  //exemplosDecisao();
  //exemplosRepeticao();
  //exemploMap();
  //exemploClasse();
  //exemploAbstracao();
  //exemploAbstracao();
  //exemploMixin();
  //exemploException();
  exemploNullSafety();
}

void exemplosTipos() {
  int quantidadeProdutos = 10;
  double precoProduto = 19.99;
  String nomeProduto = "Teclado";
  bool emEstoque = true;
  var categoriaProduto = "Informática";

  print('Tipos de dados em Dart\n');
  print('int: $quantidadeProdutos');
  print('double: $precoProduto');
  print('String: $nomeProduto');
  print('Bool: $emEstoque');
  print('var: $categoriaProduto');
}

void exemplosDecisao() {
  double valorPedido = 0;

  print('Estruturas de Decisão em Dart\n');

  print('If Else\n');
  if (valorPedido > 99.99) {
    print("Pedido com frete grátis");
  } else {
    print("Pedido com frete pago");
  }

  print('Switch Case\n');
  switch (valorPedido) {
    case 0:
      print("Pedido vazio");
      break;
    case < 100:
      print("Pedido com frete pago");
      break;
    default:
      print("Pedido com frete grátis");
  }
}

void exemplosRepeticao() {
  print('Estruturas de Repetição em Dart\n');
  print('for\n');
  for (int i = 0; i < 5; i++) {
    print("Contagem: $i");
  }

  print('while\n');
  int contador = 0;
  while (contador < 5) {
    print("Contagem: $contador");
    contador++;
  }

  print('for-in\n');
  List<String> produtos = ["PS5", "Xbox Series X", "Nintendo Switch"];
  for (var produto in produtos) {
    if (produto == "Xbox Series X") {
      print("Melhor console.");
    } else {
      print("Console: $produto");
    }
  }
}

void exemploMap() {
  print('Map em Dart\n');
  Map<String, double> precos = {
    "PS5": 4999.99,
    "Xbox Series X": 5299.99,
    "Nintendo Switch 2": 4399.99,
  };

  precos['PS5'] = 4799.99;
  print('Preço do PS5 atualizado: ${precos['PS5']}');
}

void exemploFuncaoAnonima() {
  print('Função Anônima em Dart\n');
  List<int> numeros = [1, 2, 3, 4, 5];
  var numerosDobrados = numeros.map((n) => n * 2).toList();

  /*   
  
  var numerosDobrados = numeros.map((n) {
    return n * 2;
  }).toList();

  */

  print('Números dobrados: $numerosDobrados');
}

class Produto {
  String nome;
  double preco;
  String categoria;

  Produto(this.nome, this.preco, this.categoria);

  void exibirProduto() {
    print(
      'Produto: ${this.nome}, Preço: ${this.preco}, Categoria: ${this.categoria}',
    );
  }
}

class VideoGame extends Produto {
  String marca;

  VideoGame(String nome, double preco, String categoria, this.marca)
    : super(nome, preco, categoria);

  @override
  void exibirProduto() {
    super.exibirProduto();
    print('Marca: ${this.marca}');
  }
}

void exemploClasse() {
  print('Orientação a Objeto em Dart\n');

  print('Classe\n');
  Produto produto1 = Produto("PS5", 5000.00, "Video games");
  produto1.exibirProduto();

  print('Herança\n');
  VideoGame ps5 = VideoGame("PS5", 5000.00, "Video games", "Sony");
  ps5.exibirProduto();
}

abstract class Documento {
  void validarDocumento();
}

class Cpf extends Documento {
  @override
  void validarDocumento() {
    print("CPF válido");
  }
}

void exemploAbstracao() {
  print("Abstração em Dart\n");
  Cpf cpf = Cpf();
  cpf.validarDocumento();
}

mixin LogOperacao {
  void log(String mensagem) {
    print("Log: $mensagem");
  }
}

class ServicoPedido with LogOperacao {
  void processarPedido() {
    log("Processando pedido...");
    log("Pedido processado!");
  }
}

void exemploMixin() {
  print("Mixin em Dart\n");
  ServicoPedido servico = ServicoPedido();
  servico.processarPedido();
}

void sacar(double valor, double saldoAtual) {
  if (valor > saldoAtual) {
    throw Exception("Saldo insuficiente");
  }
  print("Saque realizado!");
}

void exemploException() {
  print("Tratamento de Exceção em Dart\n");
  double saldo = 100.00;
  double valorSaque = 100.00;

  try {
    sacar(valorSaque, saldo);
  } catch (e) {
    print("Erro ao sacar: $e");
  } finally {
    print("Operação de saque finalizada.");
  }
}

void exemploNullSafety() {
  print("Null Safety em Dart\n");
  String? nomeProduto = null;

  if (nomeProduto != null) {
    print("Nome do produto: $nomeProduto");
  } else {
    print("Nome do produto não disponível");
  }
}
