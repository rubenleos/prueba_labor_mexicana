import 'package:flutter/material.dart';

// La lista global
final List<Tarea> milista = [];

class Tarea {
  String titulo;
  String descripsion;
  Tarea(this.titulo, this.descripsion);
}

class ListaTareaPage extends StatefulWidget {
  const ListaTareaPage({super.key});

  @override
  State<ListaTareaPage> createState() => _ListaTareaPageState();
}

class _ListaTareaPageState extends State<ListaTareaPage> {
 
  final TextEditingController _titulo = TextEditingController();
  final TextEditingController _desc = TextEditingController();

  
  void addList(String titulo, String desc) {
    milista.add(Tarea(titulo, desc));
    _titulo.clear();
    _desc.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            alignment: Alignment.center,
            child: TextFormField(
              controller: _titulo,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
          ),
          Container(
            alignment: Alignment.center,
            child: TextFormField(
              controller: _desc,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
          ),

          // 
          ListView.builder(
            itemCount: milista.length,
            itemBuilder: (context, index) {
              final item = milista[index];
              return ListTile(
                title: Text(item.titulo),
                subtitle: Text(item.descripsion),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          
          addList(_titulo.text, _desc.text);
        },
        child: const Text('ADD'),
      ),
    );
  }
}
