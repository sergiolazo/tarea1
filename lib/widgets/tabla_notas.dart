import 'package:flutter/material.dart';
import '../modelos/nota.dart';

class TablaNotas extends StatelessWidget {
  final List<Nota> notas;
  const TablaNotas({Key? key, required this.notas}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DataTable(
      headingRowColor: MaterialStateProperty.all(Colors.black),
      dataRowColor: MaterialStateProperty.all(Colors.green.shade900),
      columns: [
        DataColumn(label: Text('Título', style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Contenido', style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Fecha', style: TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold))),
      ],
      rows: notas.map((nota) => DataRow(
        cells: [
          DataCell(Center(child: Text(nota.titulo, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
          DataCell(Center(child: Text(nota.contenido, style: TextStyle(color: Colors.white)))),
          DataCell(Center(child: Text(
            "${nota.fechaActualizacion.day}/${nota.fechaActualizacion.month}/${nota.fechaActualizacion.year}",
            style: TextStyle(color: Colors.white70)
          ))),
        ],
      )).toList(),
    );
  }
}