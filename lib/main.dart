import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorUI(),
    );
  }
}

class CalculatorUI extends StatelessWidget {
  const CalculatorUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 40, 37, 37), 
      body: SafeArea(
        child: Column(
          children: [

            // 📺 PANTALLA GRANDE (estructura mejorada)
            Expanded(
              flex: 3,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(25),
                child: const Text(
                  "0",
                  style: TextStyle(
                    fontSize: 70,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // 🔘 BOTONES
            Expanded(
              flex: 7,
              child: Column(
                children: [

                  buildRow(["AC", "+/-", "%", "÷"]),
                  buildRow(["7", "8", "9", "×"]),
                  buildRow(["4", "5", "6", "−"]),
                  buildRow(["1", "2", "3", "+"]),

                
                  Expanded(
                    child: Row(
                      children: [
                        buildButton("0", flex: 2), // grande
                        buildButton("."),
                        buildButton("="), // destacado
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 FILAS
  Widget buildRow(List<String> botones) {
    return Expanded(
      child: Row(
        children: botones.map((text) => buildButton(text)).toList(),
      ),
    );
  }

  // 🔹 BOTÓN COMBINADO
  Widget buildButton(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: getColor(text),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35), // redondeado pro
            ),
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () {},
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: getTextColor(text),
            ),
          ),
        ),
      ),
    );
  }

  // 🎨 COLORES IPHONE
  Color getColor(String text) {
    if (text == "AC" || text == "+/-" || text == "%") {
      return Colors.grey[400]!;
    }
    if (text == "÷" || text == "×" || text == "−" || text == "+" || text == "=") {
      return Colors.orange;
    }
    return Colors.grey[850]!;
  }

  Color getTextColor(String text) {
    if (text == "AC" || text == "+/-" || text == "%") {
      return const Color.fromARGB(255, 242, 241, 241);
    }
    return Colors.white;
  }
}