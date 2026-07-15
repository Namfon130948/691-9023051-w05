import 'package:flutter/material.dart';
import 'screens/gunpla_list_screen.dart'; // import หน้าลิสต์รายการ

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gunpla Collection App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GunplaListScreen(), // เปลี่ยนตรงนี้ให้เปิดหน้าลิสต์เป็นหน้าแรก
    );
  }
}