import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        scaffoldBackgroundColor: const Color(0xFFFFF4DC), // สีครีมทอง
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB71C1C), // แดงเข้ม
          foregroundColor: Color(0xFFFFD700), // ทอง
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB71C1C),
            foregroundColor: Colors.white,
            minimumSize: const Size(140, 50),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Padding(   // 👈 เพิ่มเพื่อเว้นระยะ
        padding: const EdgeInsets.only(top: 24, left: 16),
        child: Row(
          children: [
            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Calculate1Page()
                      )
                  );
                },
                child: Text("พื้นที่สามเหลี่ยม")
            ),
            SizedBox(width: 12),
            ElevatedButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Calculate2Page()
                      )
                  );
                },
                child: Text("ปริมาตรลูกบาศก์")
            )
          ],
        ),
      ),
    );
  }
}

// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  //พื้นที่สามเหลี่ยม  =1/2 *ฐาน*สูง
  // output  =1/2 * input * input2

  // ------ logic การทำงาน ------
  final baseController = TextEditingController();
  final heightController = TextEditingController();

  double area = 0;
  double base = 0;
  double height = 0;

  void calculate(){
    base = double.tryParse(baseController.text) ?? 0;
    height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = base * height * 0.5;
    });
  }

  //------- หน้าจอ ------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่สามเหลี่ยม')),
      body: Column(
        children: [
          Text("ฐาน ${base} เมตร สูง ${height} เมตร"),
          Text("พื้นที่เท่ากับ ${area} ตารางเมตร"),
          TextField(
            controller: baseController,
            decoration: InputDecoration(
              label: Text("ความยาวฐาน (เมตร)"),
              icon: Icon(Icons.sports_basketball_rounded),
              iconColor: Colors.red
            ),
          ),
          TextField(
            controller: heightController,
            decoration: InputDecoration(
                label: Text("ความสูงฐาน (เมตร)"),
                icon: Icon(Icons.sports_baseball_outlined),
                iconColor: Colors.pinkAccent
            ),
          ),
          ElevatedButton(
              onPressed: calculate,
              child: Text("คำนวณ")
          )
        ],
      )
    );
  }
}
// หน้าคํานวณ 2
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // ------ logic การทำงาน ------
  final sideController = TextEditingController();

  double volume = 0;
  double side = 0;

  void calculate(){
    side = double.tryParse(sideController.text) ?? 0;

    setState(() {
      volume = side * side * side;
    });
  }

  //------- หน้าจอ ------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('คํานวณปริมาตรลูกบาศก์')),
        body: Column(
          children: [
            Text("${side} x ${side} x ${side} = ${volume}"),
            Text("ปริมาตรเท่ากับ ${volume} ลูกบาศก์เมตร"),
            TextField(
              controller: sideController,
              decoration: InputDecoration(
                  label: Text("ความยาวด้าน (เมตร)"),
                  icon: Icon(Icons.view_in_ar),
                  iconColor: Colors.blue
              ),
            ),
            SizedBox(height: 24),   // 👈 เพิ่มบรรทัดนี้
            ElevatedButton(
                onPressed: calculate,
                child: Text("คำนวณ")
            )
          ],
        )
    );
  }
}
