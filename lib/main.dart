import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(LoveCalculatorApp());

class LoveCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: LoveCalculator(),
    );
  }
}

class LoveCalculator extends StatefulWidget {
  @override
  _LoveCalculatorState createState() => _LoveCalculatorState();
}

class _LoveCalculatorState extends State<LoveCalculator> {
  // كائنات للتحكم في النص المدخل
  final TextEditingController name1Controller = TextEditingController();
  final TextEditingController name2Controller = TextEditingController();
  
  String result = "";
  int score = 0;

  void calculateLove() {
    String name1 = name1Controller.text.trim().toLowerCase();
    String name2 = name2Controller.text.trim().toLowerCase();

    if (name1.isEmpty || name2.isEmpty) {
      setState(() {
        result = "رجاءً أدخل الأسماء أولاً! ❤️";
      });
      return;
    }

    // خوارزمية بسيطة تعتمد على مجموع حروف الأسماء لتعطي نتيجة ثابتة لنفس الشخصين
    int combinedHash = name1.hashCode + name2.hashCode;
    Random random = Random(combinedHash);
    
    setState(() {
      score = random.nextInt(101); // توليد رقم بين 0 و 100
      if (score > 80) result = "حب أبدي وتوافق مذهل! 😍";
      else if (score > 50) result = "علاقة جيدة جداً.. استمروا! ✨";
      else result = "ربما تحتاجون لمزيد من الوقت.. ☕";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("مقياس الحب الذكي")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, color: Colors.pink, size: 80),
            SizedBox(height: 20),
            TextField(
              controller: name1Controller,
              decoration: InputDecoration(labelText: "اسمك", border: OutlineInputBorder()),
            ),
            SizedBox(height: 15),
            TextField(
              controller: name2Controller,
              decoration: InputDecoration(labelText: "اسم الطرف الآخر", border: OutlineInputBorder()),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: calculateLove,
              child: Text("احسب النسبة", style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
            ),
            SizedBox(height: 30),
            if (score > 0 || result.isNotEmpty) ...[
              Text("$score%", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.pink)),
              Text(result, style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic)),
            ]
          ],
        ),
      ),
    );
  }
}