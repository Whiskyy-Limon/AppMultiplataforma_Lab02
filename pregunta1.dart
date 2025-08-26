// Clase base Vehiculo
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

// Subclase Auto que hereda de Vehiculo
class Auto extends Vehiculo {
  String combustible;

  Auto({
    required String marca,
    required String modelo,
    required int anio,
    required this.combustible,
  }) : super(marca: marca, modelo: modelo, anio: anio);

  @override
  void mostrarInfo() {
    print('Auto: $marca $modelo ($anio), Combustible: $combustible');
  }
}

// Ejemplo en main
void main() {
  final vehiculo = Vehiculo(marca: 'Toyota', modelo: 'Corolla', anio: 2020);
  vehiculo.mostrarInfo();

  final auto = Auto(marca: 'Tesla', modelo: 'Model 3', anio: 2022, combustible: 'Eléctrico');
  auto.mostrarInfo();
}
