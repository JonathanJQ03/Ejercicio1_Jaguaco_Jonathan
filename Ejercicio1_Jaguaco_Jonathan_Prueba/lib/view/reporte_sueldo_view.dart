import 'package:flutter/material.dart';


class sueldoView extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final sueldo = ModalRoute.of(context)!.settings.arguments as double;
    return Scaffold(
      appBar: AppBar(
        title: Text("Sueldo a Pagar USD"),

      ),
      body: Center(
        child: Text(sueldo.toStringAsFixed(2),
          style: TextStyle(
              fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.red,

          ),
          textAlign: TextAlign.center,
        ),

      ),
    );
  }


}