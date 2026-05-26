import 'dart:ffi';

void main() {
  String nome = "laranja";
  double peso = 98.0;
  int diasDesdeColheita = 30;
  int diasParaMadura = 20;
  String sabor = "Cítrica";
  bool isMadura;
  String cor = "Verde e Amarela";
  if (diasDesdeColheita >= 30) {
    isMadura = true;
  } else {
    isMadura = false;
  }
  print(
    funcQuantosDiasFaltam(
      fruta: nome,
      pesoFruta: peso,
      dias: diasDesdeColheita,
      diasNecess: diasParaMadura,
      madura: isMadura,
    ), //Atividade de Quantos dias Faltam
  );
  Legumes macaxeira1 = Legumes("Macaxeira", 1200.0, "Marrom", true);
  Fruta banana1 = Fruta("Banana", 75, "Amarela", "Doce", 20);
  Citricas limao1 = Citricas("Limão", 100, "Verde", "Azedo", 25, 90);
  Nozes macadamia1 = Nozes("Macadâmia", 2, "Branco Amarelado", "suave", 20, 70);
  macadamia1.printAlimento();
  banana1.printAlimento();
  macaxeira1.printAlimento();
  limao1.printAlimento();
  macaxeira1.PrecisaCozinhas();
  limao1.fazerSuco(); // Atividade de Entendendo Herança
}

bool funcEstaMadura(int dias1) {
  if (dias1 >= 30) {
    return true;
  } else {
    return false;
  }
}

String funcQuantosDiasFaltam({
  required String fruta,
  required double pesoFruta,
  required int dias,
  required int diasNecess,
  required bool madura,
}) {
  String mad = madura ? "está madura" : "não está madura!";
  return "A $fruta pesa $pesoFruta gramas! Ela foi colhida há $dias dias e precisa de $diasNecess para amadurecer, logo, a $fruta $mad";
}

class Fruta extends Alimento implements bolo {
  String sabor;
  int diasDesdeColheita;
  bool? isMadura;

  Fruta(
    String nome,
    double peso,
    String cor,
    this.sabor,
    this.diasDesdeColheita, {
    this.isMadura,
  }) : super(nome, peso, cor);
  //métodos são funções dentro de uma classe
  estaMadura(int DiasParaMadura) {
    isMadura = diasDesdeColheita >= DiasParaMadura;
    print(
      "A sua $nome foi colhida a $diasDesdeColheita dias, e precisa de $DiasParaMadura para poder comer. Ela está madura? $isMadura",
    );
  }

  void fazerSuco() {
    print("Você fez um ótimo suco de $nome");
  }

  @override
  void SepararIngredientes() {
    print("Catar a fruta");
  }

  @override
  void fazerMassa() {
    print("Misturar a fruta");
  }

  @override
  void assar() {
    print("Por no forno a fruta");
  }
}

class Alimento {
  String nome;
  double peso;
  String cor;
  Alimento(this.nome, this.peso, this.cor);
  void printAlimento() {
    print("Este(a) $nome pesa $peso e é $cor");
  }
}

class Legumes extends Alimento {
  bool isPrecisaCozinhar;
  Legumes(String nome, double peso, String cor, this.isPrecisaCozinhar)
    : super(nome, peso, cor);
  void PrecisaCozinhas() {
    if (isPrecisaCozinhar) {
      print("Pronto, o $nome esta cozinhando");
    } else {
      print("$nome Nem precisa cozinhas ");
    }
  }
}

class Citricas extends Fruta {
  double nivelAzedo;

  Citricas(
    String nome,
    double peso,
    String cor,
    String sabor,
    int diasDesdeColheita,
    this.nivelAzedo,
  ) : super(nome, peso, cor, sabor, diasDesdeColheita);
  void existeRefri(bool existe) {
    if (existe) {
      print("Existe refrigerante de $nome");
    } else {
      print("não existe");
    }
  }

  @override
  void fazerMassa() {
    print("Adicionar bicarbonato para tirar a acidez");
    super.fazerMassa();
  }
}

class Nozes extends Fruta {
  double porcentagemOleoNatural;
  Nozes(
    String nome,
    double peso,
    String cor,
    String sabor,
    int diasDesdeColheita,
    this.porcentagemOleoNatural,
  ) : super(nome, peso, cor, sabor, diasDesdeColheita);

  @override
  void SepararIngredientes() {
    print("Catar as cascas");
    super.SepararIngredientes();
  }
}

abstract class bolo {
  void SepararIngredientes() {}
  void fazerMassa() {}
  void assar() {}
}
