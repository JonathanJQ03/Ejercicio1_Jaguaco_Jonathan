import 'package:flutter/material.dart';
import '../widgets/inputs_sueldos.dart';
import '../widgets/boton_sueldo_widget.dart';
import '../controller/sueldo_controller.dart';

class HomeView extends StatefulWidget{
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>{

  final controlladorSueldo = SueldoController();

  final edadEmpleado = TextEditingController();
  final aniosServicio = TextEditingController();

  void _conocerSueldo(){
    final sueldo = controlladorSueldo.calcularSueldo(edadEmpleado.text,aniosServicio.text);
    //Para usar lo que nos mando a investigar solo uso el metodo pushNamed del navigator para enviar
    //A otra pantalla pero poder enviar argumentos a esta misma
    Navigator.pushNamed(context, '/resultado', arguments: sueldo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora de Sueldo"),

      ),

      body: Column(
        children: [
          SizedBox(height: 20),
          camposSalario(controller: edadEmpleado, label: "Edad del Empleado:"),
          SizedBox(height: 40),
          camposSalario(controller: aniosServicio, label: "Años de Servicio:"),
          SizedBox(height: 40),
          btnImprimirSueldo(funcionArgumento: _conocerSueldo),
        ],
      ),
    );
  }

}