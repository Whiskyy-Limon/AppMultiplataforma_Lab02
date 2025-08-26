// Clase abstracta Empleado
abstract class Empleado {
  String nombre;
  double salario;

  Empleado({
    required this.nombre,
    required this.salario,
  });

  // Método abstracto
  double calcularBonificacion();

  // Método concreto
  void mostrarDatos() {
    print('Empleado: $nombre, Salario: \$${salario.toStringAsFixed(2)}');
  }
}

// Subclase Gerente
class Gerente extends Empleado {
  Gerente({required String nombre, required double salario})
      : super(nombre: nombre, salario: salario);

  @override
  double calcularBonificacion() {
    return salario * 0.20; // 20% de bonificación
  }
}

// Subclase Operario
class Operario extends Empleado {
  Operario({required String nombre, required double salario})
      : super(nombre: nombre, salario: salario);

  @override
  double calcularBonificacion() {
    return salario * 0.10; // 10% de bonificación
  }
}

void main() {
  final gerente = Gerente(nombre: 'Laura', salario: 5000);
  final operario = Operario(nombre: 'Pedro', salario: 2000);

  gerente.mostrarDatos();
  print('Bonificación: \$${gerente.calcularBonificacion().toStringAsFixed(2)}\n');

  operario.mostrarDatos();
  print('Bonificación: \$${operario.calcularBonificacion().toStringAsFixed(2)}');
}
