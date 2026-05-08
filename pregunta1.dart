import 'dart:math';

class Figura {
  String nombre;
  String color;
  int numLados;

  Figura(this.nombre, this.color, this.numLados);

  String describir() {
    return 'Figura: $nombre, Color: $color, Lados: $numLados';
  }

  void mostrarInfo() {
    print(describir());
    print('¿Tiene muchos lados? ${tieneMuchosLados()}');
  }

  bool tieneMuchosLados() {
    return numLados > 4;
  }
}

class Circulo extends Figura {
  Circulo(String color) : super('Círculo', color, 0);

  @override
  String describir() {
    return 'Figura: $nombre, Color: $color, Sin lados (es un círculo)';
  }

  double calcularArea(double radio) {
    return pi * radio * radio;
  }
}

void main() {
  Figura fig = Figura('Hexágono', 'Rojo', 6);
  fig.mostrarInfo();

  Circulo circ = Circulo('Azul');
  circ.mostrarInfo();
  print(
    'Área del círculo (radio 5): ${circ.calcularArea(5).toStringAsFixed(2)}',
  );
}
