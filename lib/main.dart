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
    foodMenu("ข้าวผัด", "30"),
    foodMenu("ผัดกะเพรา", "40"),
    foodMenu("ต้มยำกุ้ง", "50"),
    foodMenu("ส้มตำ", "25"),
    foodMenu("แกงเขียวหวาน", "60"),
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
            title: Text("เมนูที่ ${index + 1}"),
            subtitle: Text(food.foodname + " ราคา ${food.foodprice} บาท"),
          );
        },
      ),
    );
  }
}
