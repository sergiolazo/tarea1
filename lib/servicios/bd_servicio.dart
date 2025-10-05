import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../modelos/nota.dart';

class BdServicio {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await inicializarDb();
    return _db!;
  }

  Future<Database> inicializarDb() async {
    final ruta = join(await getDatabasesPath(), 'notas.db');
    return await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notas(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT,
            contenido TEXT,
            fechaActualizacion TEXT,
            sincronizada INTEGER
          )
        ''');
        // 5 notas de ejemplo
        await db.insert('notas', Nota(
          titulo: 'Nota 1',
          contenido: 'Contenido de nota 1',
          fechaActualizacion: DateTime.now(),
          sincronizada: true,
        ).toMap());
        await db.insert('notas', Nota(
          titulo: 'Nota 2',
          contenido: 'Contenido de nota 2',
          fechaActualizacion: DateTime.now(),
          sincronizada: true,
        ).toMap());
        await db.insert('notas', Nota(
          titulo: 'Nota 3',
          contenido: 'Contenido de nota 3',
          fechaActualizacion: DateTime.now(),
          sincronizada: true,
        ).toMap());
        await db.insert('notas', Nota(
          titulo: 'Nota 4',
          contenido: 'Contenido de nota 4',
          fechaActualizacion: DateTime.now(),
          sincronizada: true,
        ).toMap());
        await db.insert('notas', Nota(
          titulo: 'Nota 5',
          contenido: 'Contenido de nota 5',
          fechaActualizacion: DateTime.now(),
          sincronizada: true,
        ).toMap());
      },
    );
  }

  Future<List<Nota>> obtenerNotas() async {
    final dbCliente = await db;
    final resultado = await dbCliente.query('notas');
    return resultado.map((e) => Nota.fromMap(e)).toList();
  }

  Future<int> insertarNota(Nota nota) async {
    final dbCliente = await db;
    return await dbCliente.insert('notas', nota.toMap());
  }

  Future<int> actualizarNota(Nota nota) async {
    final dbCliente = await db;
    return await dbCliente.update('notas', nota.toMap(), where: 'id = ?', whereArgs: [nota.id]);
  }

  Future<int> eliminarNota(int id) async {
    final dbCliente = await db;
    return await dbCliente.delete('notas', where: 'id = ?', whereArgs: [id]);
  }
}