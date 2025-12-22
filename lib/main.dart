import 'package:flutter/material.dart';
import 'food.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'CW3'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menus = [
    foodMenu("ข้าวกะเพรา", "70", "assets/images/m1.jpg"),
    foodMenu("ผัดไท", "70", "assets/images/m2.jpg"),
    foodMenu("ซูชิ", "15", "assets/images/m3.jpg"),
    foodMenu("บารบีคิว", "15", "assets/images/m4.jpg"),
    foodMenu("ซาลาเปา", "15", "assets/images/m5.jpg"),
    foodMenu("กุ้งเผา", "70", "assets/images/m6.jpg"),
    foodMenu("ต้มมะระ", "70", "assets/images/m7.jpg"),
    foodMenu("ปลาทอด", "180", "assets/images/m8.jpg"),
    foodMenu("แหนมเนือง", "200", "assets/images/m9.jpg"),
    foodMenu("เบอร์เกอร์", "90", "assets/images/m10.jpg"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: menus.length,
        itemBuilder: (BuildContext context, int index) {
          foodMenu food = menus[index];
          return ListTile(
            leading: Image.asset(food.img),
            title: Text("เมนูที่ ${index + 1}" + ". " + food.foodname),
            subtitle: Text(food.foodname + " ราคา ${food.foodprice} บาท"),
          );
        },
      ),
    );
  }
}
