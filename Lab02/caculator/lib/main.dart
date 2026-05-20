import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator UI',
      theme: ThemeData.dark(),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = '0';

  void onPress(String value) {
    setState(() {
      if (value == 'C') {
        input = '0';
      } else if (value == 'DEL') {
        if (input.length > 1) {
          input = input.substring(0, input.length - 1);
        } else {
          input = '0';
        }
      } else if (value == '=') {
       
      } else {
        if (input == '0') {
          input = value;
        } else {
          input += value;
        }
      }
    });
  }

  Widget calcButton(String text,
      {Color bgColor = const Color(0xFF2D2D2D), Color textColor = Colors.white}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 70,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () => onPress(text),
            child: Text(
              text,
              style: TextStyle(fontSize: 24, color: textColor),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E1E1E),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(20),
                child: Text(
                  input,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton('C', bgColor: Colors.redAccent),
                    calcButton('DEL', bgColor: Colors.orange),
                    calcButton('%', bgColor: Colors.blueGrey),
                    calcButton('/', bgColor: Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    calcButton('7'),
                    calcButton('8'),
                    calcButton('9'),
                    calcButton('*', bgColor: Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    calcButton('4'),
                    calcButton('5'),
                    calcButton('6'),
                    calcButton('-', bgColor: Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    calcButton('1'),
                    calcButton('2'),
                    calcButton('3'),
                    calcButton('+', bgColor: Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    calcButton('0'),
                    calcButton('.'),
                    calcButton('=', bgColor: Colors.green),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),

    );
  }
}