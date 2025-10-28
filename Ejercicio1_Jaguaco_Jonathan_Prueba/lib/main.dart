import 'package:flutter/material.dart';
import 'package:jaguaco_prueba_p1/view/home_view.dart';
import 'package:jaguaco_prueba_p1/view/reporte_sueldo_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
//DEBO DEFINIR UN WIDGET DE INICIO
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/', //Define cual pantalla se muestra primero al arrancar la app
      //Mapa de rutas
      routes: {
          '/': (context) => HomeView(),
          '/resultado': (context) => sueldoView(),


      },
      theme: ThemeData(
        //Color fondo body
        scaffoldBackgroundColor: Color.fromRGBO(237, 242, 244,10),
        appBarTheme: AppBarTheme(
          backgroundColor: Color.fromRGBO(43, 45, 66,10),
          foregroundColor: Colors.white,
        ),

    ),

    );
  }
}

