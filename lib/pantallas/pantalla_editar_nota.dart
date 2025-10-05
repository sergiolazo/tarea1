import 'package:flutter/material.dart';
import '../servicios/bd_servicio.dart';
import '../modelos/nota.dart';

class PantallaEditarNota extends StatefulWidget {
  const PantallaEditarNota({Key? key}) : super(key: key);

  @override
  State<PantallaEditarNota> createState() => _PantallaEditarNotaState();
}

class _PantallaEditarNotaState extends State<PantallaEditarNota> {
  final tituloController = TextEditingController();
  final contenidoController = TextEditingController();
  final bdServicio = BdServicio();

  Future<void> _guardarNota() async {
    final nota = Nota(
      titulo: tituloController.text,
      contenido: contenidoController.text,
      fechaActualizacion: DateTime.now(),
      sincronizada: false,
    );
    await bdServicio.insertarNota(nota);
    Navigator.pop(context);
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
              children: [
                SizedBox(height: 48),
                Text('Nueva Nota',
                  style: TextStyle(color: Colors.yellowAccent, fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: tituloController,
                    decoration: InputDecoration(
                      hintText: 'Título',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: TextField(
                    controller: contenidoController,
                    decoration: InputDecoration(
                      hintText: 'Contenido',
                      filled: true,
                      fillColor: Colors.white24,
                      hintStyle: TextStyle(color: Colors.white70),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _guardarNota,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellowAccent,
                    foregroundColor: Colors.black,
                  ),
                  child: Text('Guardar', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}