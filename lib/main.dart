import 'package:flutter/material.dart';
import 'package:tarea1/modelos/usuario.dart';
import 'pantallas/pantalla_ingreso.dart';
import 'pantallas/pantalla_registro.dart';
import 'pantallas/pantalla_notas.dart';
import 'pantallas/pantalla_editar_nota.dart';

void main() {
  runApp(const AppNotas());
}

class AppNotas extends StatelessWidget {
  const AppNotas({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Notas',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaIngreso(),
        '/registro': (context) => const PantallaRegistro(),
        '/notas': (context) {
          final usuario = ModalRoute.of(context)!.settings.arguments as Usuario;
          return PantallaNotas(usuario: usuario);
        },
        '/editar_nota': (context) => const PantallaEditarNota(),
      },
    );
  }
}