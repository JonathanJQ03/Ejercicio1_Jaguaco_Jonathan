class Sueldo{

  final double edadEmpleado;
  final double aniosServicio;
  final double sueldoBase = 35000;
  int contadorAniosServicio = 0;
  //Parseo directamente en el constructor pq aun no tengo el dato para parsearlo
  Sueldo({required this.edadEmpleado, required this.aniosServicio}) {
    contadorAniosServicio = aniosServicio.toInt(); // convierte double a int
  }

  double sueldoFinal = 0;

  //Esta es mi regla de negocio que maneja lo que pide el ejercicio
  double calcularSueldo(){
    int sumatorioAnios = 0;
    //Primero busco la forma de encontrar el 100*(años de servicio)
    for (int i = 1; i <= contadorAniosServicio; i++) {
      sumatorioAnios += i;
    }

    //Obtengo mi valor del total de años de servicios y puedo hacer la formula
    sueldoFinal = sueldoBase + edadEmpleado + 100*(sumatorioAnios);
    return sueldoFinal;
  }

}