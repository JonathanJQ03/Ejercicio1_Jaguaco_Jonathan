import 'package:flutter/material.dart';
//Como el textfield solo va enviar datos entonces
//No es necesario que usemos un estado cambiante
class camposSalario extends StatelessWidget{
  //Este TextField debe ser dinamico por ende debe tener un constructor
  //Este constructor definira q parametros pasar si usare mi widget en otro lado

  //Esto de aqui es la cajita q guardara la info del textfield
  final TextEditingController controller;
  final String label;
  //Constructor
  camposSalario({ required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      //esto de aqui define donde guardare mi info
      controller: controller,
      decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder()
      ),
      //No olvidar que debemos tener validaciones
    );
  }

}