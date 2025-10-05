import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import '../modelos/usuario.dart';
import '../modelos/nota.dart';
import '../servicios/bd_servicio.dart';
import '../widgets/tabla_notas.dart';

class PantallaNotas extends StatefulWidget {
  final Usuario usuario;
  const PantallaNotas({Key? key, required this.usuario}) : super(key: key);

  @override
  State<PantallaNotas> createState() => _PantallaNotasState();
}

class _PantallaNotasState extends State<PantallaNotas> {
  List<Nota> notas = [];
  final bdServicio = BdServicio();

  late StreamSubscription<List<ConnectivityResult>> _subscription;
  bool online = true;

  Future<void> _cargarNotas() async {
    notas = await bdServicio.obtenerNotas();
    setState(() {});
  }

  void _cerrarSesion() {
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  void initState() {
    super.initState();
    _cargarNotas();
    _subscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> resultados) {
      setState(() {
        online = resultados.any((resultado) => resultado != ConnectivityResult.none);
      });
    });
    Connectivity().checkConnectivity().then((List<ConnectivityResult> resultados) {
      setState(() {
        online = resultados.any((resultado) => resultado != ConnectivityResult.none);
      });
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notas registradas',
            style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[900],
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.yellowAccent),
            tooltip: 'Cerrar sesión',
            onPressed: _cerrarSesion,
          ),
        ],
      ),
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
                SizedBox(height: 24),
                Text(
                  online ? 'Conectado a Internet' : 'Sin conexión',
                  style: TextStyle(
                    color: online ? Colors.greenAccent : Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12),
                TablaNotas(notas: notas),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.pushNamed(context, '/editar_nota');
                    await _cargarNotas();
                  },
                  child: Text('Agregar Nota', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellowAccent,
                    foregroundColor: Colors.black,
                  ),
                ),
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
import '../modelos/usuario.dart';
import '../modelos/nota.dart';
import '../servicios/bd_servicio.dart';
import '../widgets/tabla_notas.dart';

class PantallaNotas extends StatefulWidget {
  final Usuario usuario;
  const PantallaNotas({Key? key, required this.usuario}) : super(key: key);

  @override
  State<PantallaNotas> createState() => _PantallaNotasState();
}

class _PantallaNotasState extends State<PantallaNotas> {
  List<Nota> notas = [];
  final bdServicio = BdServicio();

  Future<void> _cargarNotas() async {
    notas = await bdServicio.obtenerNotas();
    setState(() {});
  }

  void _cerrarSesion() {
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  void initState() {
    super.initState();
    _cargarNotas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notas registradas',
            style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[900],
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.yellowAccent),
            tooltip: 'Cerrar sesión',
            onPressed: _cerrarSesion,
          ),
        ],
      ),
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
                SizedBox(height: 24),
                TablaNotas(notas: notas),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.pushNamed(context, '/editar_nota');
                    await _cargarNotas();
                  },
                  child: Text('Agregar Nota', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellowAccent,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/



/* 
import 'package:flutter/material.dart';
import '../modelos/usuario.dart';
import '../modelos/nota.dart';
import '../servicios/bd_servicio.dart';
import '../widgets/tabla_notas.dart';

class PantallaNotas extends StatefulWidget {
  final Usuario usuario;
  const PantallaNotas({Key? key, required this.usuario}) : super(key: key);

  @override
  State<PantallaNotas> createState() => _PantallaNotasState();
}

class _PantallaNotasState extends State<PantallaNotas> {
  List<Nota> notas = [];
  final bdServicio = BdServicio();

  Future<void> _cargarNotas() async {
    notas = await bdServicio.obtenerNotas();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _cargarNotas();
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
                Text('Notas registradas',
                  style: TextStyle(color: Colors.yellowAccent, fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                TablaNotas(notas: notas),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.pushNamed(context, '/editar_nota');
                    await _cargarNotas();
                  },
                  child: Text('Agregar Nota', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellowAccent,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/