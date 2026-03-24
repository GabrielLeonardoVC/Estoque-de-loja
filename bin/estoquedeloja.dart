import "dart:io";
void main() {
  List<Map<String, dynamic>> produtos=[];

  while (true) {
    print("===== MENU =====");
    print("1 - Cadastrar produto");
    print("2 - Listar produtos");
    print("3 - Excluir produto");
    print("4 - Alterar quantidade");
    print("5 - Sair");

    String? opcao=stdin.readLineSync();

    if (opcao=='1') {
      print("Nome do produto:");
      String? nome=stdin.readLineSync();

      print("Quantidade inicial:");
      int quantidade=int.parse(stdin.readLineSync()!);

      print("Preço:");
      double preco=double.parse(stdin.readLineSync()!);

      produtos.add({'nome': nome ?? '', 'qtd': quantidade, 'preco': preco});

      print("Produto cadastrado!");
    } else if (opcao=='2') {
      if (produtos.isEmpty) {
        print("Nenhum produto.");
      } else {
        for (var p in produtos) {
          print("Nome: ${p['nome']}");
          print("Quantidade: ${p['qtd']}");
          print("Preço: ${p['preco']}");
        }
      }
    } else if (opcao=='3') {
      print("Digite o nome do produto:");
      String? nome=stdin.readLineSync();

      produtos.removeWhere((p)=>p['nome']==nome);

      print("Produto removido!");
    } else if (opcao=='4') {
      print("Nome do produto:");
      String? nome=stdin.readLineSync();

      var produto=produtos.firstWhere(
        (p)=>p['nome']==nome,
        orElse: ()=>{},
      );

      if (produto.isEmpty) {
        print("Produto não encontrado!");
      } else {
        print("Digite a quantidade (+ adiciona / - remove):");
        int valor = int.parse(stdin.readLineSync()!);

        produto['qtd']+=valor;

        if (produto['qtd']< 0) produto['qtd']=0;

        print("Quantidade atualizada!");
      }
    } else if (opcao=='5') {
      print("Encerrando...");
      break;
    } else {
      print("Opção inválida!");
    }
  }
}
