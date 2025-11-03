import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  @override
  _CalculateHomeState createState() => _CalculateHomeState();
}

class _CalculateHomeState extends State<CalculatorHome> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();
  String result = "";

  void calculate(String operator) {
    int num1 = int.tryParse(num1Controller.text) ?? 0;
    int num2 = int.tryParse(num2Controller.text) ?? 0;
    int num3 = 0;

    switch (operator) {
      case '+':
        num3 = num1 + num2;
        break;
      case '-':
        num3 = num1 - num2;
        break;
      case '*':
        num3 = num1 * num2;
        break;
      case '/':
        num3 = num2 != 0 ? num1 ~/ num2 : 0;
        break;
    }

    setState(() {
      result = 'Result:$num3';
    });
  }

  void reset() {
    setState(() {
      num1Controller.clear();
      num2Controller.clear();
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text('Simple Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              decoration: InputDecoration(labelText: 'Enter First Number'),
              showCursor: true,
              cursorColor: Colors.pink,
              cursorWidth: 10,
              cursorHeight: 2,
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: num2Controller,
              decoration: InputDecoration(labelText: 'Enter Second Number'),
              showCursor: true,
              cursorColor: Colors.black,
              cursorWidth: 10,
              cursorHeight: 2,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ["+", "-", "*", "/"].map((op) {
                return ElevatedButton(
                  onPressed: () => calculate(op),
                  child: Text(op),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: reset, child: Text('Reset')),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 40, color: Colors.pink)),
          ],
        ),
      ),
    );
  }
}
