import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    // Esta variable es local al método build.
    // Aunque cambie, el widget no se vuelve a renderizar.
    //int counter = 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Stateless (Reto)'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('counter:', style: TextStyle(fontSize: 16)),
            Text(
              '$counter',
              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            counter++;
            print('El valor interno es: $counter');
          });

          // Verás el cambio en la consola, pero NO en el celular.
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
