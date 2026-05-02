import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(BilimselHesapMakinesi());
}

class BilimselHesapMakinesi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bilimsel Hesap Makinesi',
      theme: ThemeData.dark(), // Fotoğraftaki gibi koyu tema
      home: HesapMakinesiEkrani(),
    );
  }
}

class HesapMakinesiEkrani extends StatefulWidget {
  @override
  _HesapMakinesiEkraniState createState() => _HesapMakinesiEkraniState();
}

class _HesapMakinesiEkraniState extends State<HesapMakinesiEkrani> {
  String denklem = "0";
  String sonuc = "0";

  // Butona basıldığında çalışacak fonksiyon
  buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        denklem = "0";
        sonuc = "0";
      } else if (buttonText == "⌫") {
        denklem = denklem.substring(0, denklem.length - 1);
        if (denklem == "") denklem = "0";
      } else if (buttonText == "=") {
        try {
          Parser p = Parser();
          Expression exp = p.parse(denklem);
          ContextModel cm = ContextModel();
          sonuc = '${exp.evaluate(EvaluationType.REAL, cm)}';
        } catch (e) {
          sonuc = "Hata";
        }
      } else {
        if (denklem == "0") {
          denklem = buttonText;
        } else {
          denklem = denklem + buttonText;
        }
      }
    });
  }

  // Buton tasarlayan yardımcı fonksiyon
  Widget buildButton(String text, Color color, {double widthFactor = 1.0}) {
    return Expanded(
      flex: widthFactor.toInt(),
      child: Container(
        margin: EdgeInsets.all(2),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // EKRAN (Sonucun göründüğü yer)
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    denklem,
                    style: TextStyle(fontSize: 30, color: Colors.white70),
                  ),
                  SizedBox(height: 10),
                  Text(
                    sonuc,
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // BUTONLAR (Fotoğraftaki dizilim)
          Column(
            children: [
              Row(
                children: [
                  buildButton("sin(", Color(0xFF2E4D68)),
                  buildButton("cos(", Color(0xFF2E4D68)),
                  buildButton("tan(", Color(0xFF2E4D68)),
                  buildButton("log(", Color(0xFF2E4D68)),
                ],
              ),
              Row(
                children: [
                  buildButton("sqrt(", Color(0xFF2E4D68)),
                  buildButton("^", Color(0xFF2E4D68)),
                  buildButton("(", Color(0xFF2E4D68)),
                  buildButton(")", Color(0xFF2E4D68)),
                ],
              ),
              Row(
                children: [
                  buildButton("7", Color(0xFF333333)),
                  buildButton("8", Color(0xFF333333)),
                  buildButton("9", Color(0xFF333333)),
                  buildButton("*", Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("4", Color(0xFF333333)),
                  buildButton("5", Color(0xFF333333)),
                  buildButton("6", Color(0xFF333333)),
                  buildButton("/", Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("1", Color(0xFF333333)),
                  buildButton("2", Color(0xFF333333)),
                  buildButton("3", Color(0xFF333333)),
                  buildButton("-", Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("0", Color(0xFF333333)),
                  buildButton(".", Color(0xFF333333)),
                  buildButton("⌫", Colors.pinkAccent),
                  buildButton("+", Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("C", Colors.redAccent, widthFactor: 1),
                  buildButton("=", Colors.green, widthFactor: 2),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
