import 'package:flutter/material.dart';

class SimpleColorPage extends StatefulWidget {
  const SimpleColorPage({super.key});

  @override
  State<SimpleColorPage> createState() => _SimpleColorPageState();
}

class _SimpleColorPageState extends State<SimpleColorPage> {
  bool _isblue = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: _isblue ? 180 : 100,
              height: 150,
              decoration: BoxDecoration(
                color: _isblue ? Colors.blue : Colors.red,
                shape: _isblue ? BoxShape.circle : BoxShape.rectangle,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isblue = !_isblue;
                });
              },
              child: const Text('Alter button'),
            ),
          ],
        ),
      ),
    );
  }
}
