import 'package:flutter/material.dart';
import '../servicios/autenticacion_servicio.dart';

class PantallaIngreso extends StatefulWidget {
  const PantallaIngreso({Key? key}) : super(key: key);

  @override
  State<PantallaIngreso> createState() => _PantallaIngresoState();
}

class _PantallaIngresoState extends State<PantallaIngreso> {
  final correoController = TextEditingController();
  final contrasenaController = TextEditingController();
  String? error;

  Future<void> _ingresar() async {
    try {
      final usuario = await AutenticacionServicio().ingresar(correoController.text, contrasenaController.text);
      Navigator.pushReplacementNamed(context, '/notas', arguments: usuario);
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  Future<void> _ingresarConGoogle() async {
    try {
      final usuario = await AutenticacionServicio().ingresarConGoogle();
      if (usuario != null) {
        Navigator.pushReplacementNamed(context, '/notas', arguments: usuario);
      } else {
        setState(() => error = 'Inicio de sesión con Google cancelado o fallido');
      }
    } catch (e) {
      setState(() => error = 'Error al iniciar sesión con Google: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Ingresar',
                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: correoController,
                    decoration: InputDecoration(
                      hintText: 'Correo',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: const Color.fromARGB(255, 214, 241, 215), fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: contrasenaController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Contraseña',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: const Color.fromARGB(255, 214, 241, 215), fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _ingresar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 6, 112, 15),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Ingresar', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 18),
                ElevatedButton.icon(
                  icon: Icon(Icons.account_circle, color: Colors.white),
                  label: Text('Ingresar con Google', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _ingresarConGoogle,
                ),
                if (error != null) ...[
                  SizedBox(height: 16),
                  Text(error!, style: TextStyle(color: const Color.fromARGB(255, 253, 252, 252), fontWeight: FontWeight.bold)),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}







/*
import 'package:flutter/material.dart';
import '../servicios/autenticacion_servicio.dart';

class PantallaIngreso extends StatefulWidget {
  const PantallaIngreso({Key? key}) : super(key: key);

  @override
  State<PantallaIngreso> createState() => _PantallaIngresoState();
}

class _PantallaIngresoState extends State<PantallaIngreso> {
  final correoController = TextEditingController();
  final contrasenaController = TextEditingController();
  String? error;

  Future<void> _ingresar() async {
    try {
      final usuario = await AutenticacionServicio().ingresar(correoController.text, contrasenaController.text);
      Navigator.pushReplacementNamed(context, '/notas', arguments: usuario);
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Ingresar',
                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: correoController,
                    decoration: InputDecoration(
                      hintText: 'Correo',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: const Color.fromARGB(255, 214, 241, 215), fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: contrasenaController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Contraseña',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: const Color.fromARGB(255, 214, 241, 215), fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _ingresar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 6, 112, 15),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Ingresar', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                if (error != null) ...[
                  SizedBox(height: 16),
                  Text(error!, style: TextStyle(color: const Color.fromARGB(255, 253, 252, 252), fontWeight: FontWeight.bold)),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/
