import 'package:flutter/material.dart';


class btnImprimirSueldo extends StatelessWidget{
  //voidCallckBack funcion q no recibe argumento y no retorna
  //Esta funcion se encarga de venir como parametro al widget
  final VoidCallback funcionArgumento;

  btnImprimirSueldo({required this.funcionArgumento});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: funcionArgumento,
      child: Text("Calcular Sueldo"),
    );
  }

}