import '../model/sueldo_model.dart';

class SueldoController{

  double calcularSueldo(String edadEmpleado, String aniosServicio) {
    double edad = double.tryParse(edadEmpleado) ?? 0;
    double anios = double.tryParse(aniosServicio) ?? 0;
    Sueldo sueldo = Sueldo(edadEmpleado: edad, aniosServicio: anios);

    return sueldo.calcularSueldo();
  }
}