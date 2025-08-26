class Vehiculo {
  String marca;
  String modelo;
  int anio;

  Vehiculo({
    required this.marca,
    required this.modelo,
    required this.anio,
  });

  void mostrarInfo() {
    print('Vehículo: $marca $modelo ($anio)');
  }
}

class Auto extends Vehiculo {
  String combustible;

  // Constructor normal
  Auto({
    required String marca,
    required String modelo,
    required int anio,
    required this.combustible,
  }) : super(marca: marca, modelo: modelo, anio: anio);

  // Constructor con nombre para Auto eléctrico
  Auto.electrico({
    required String marca,
    required String modelo,
    required int anio,
  }) : combustible = 'Eléctrico',
       super(marca: marca, modelo: modelo, anio: anio);

  @override
  void mostrarInfo() {
    print('Auto: $marca $modelo ($anio), Combustible: $combustible');
  }
}

void main() {
  final auto1 = Auto(marca: 'Ford', modelo: 'Focus', anio: 2018, combustible: 'Gasolina');
  auto1.mostrarInfo();

  final auto2 = Auto.electrico(marca: 'Tesla', modelo: 'Model S', anio: 2023);
  auto2.mostrarInfo();
}
