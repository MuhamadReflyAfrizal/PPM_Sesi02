import 'package:flutter/material.dart';
import 'models/student_profile.dart';
import 'models/product_item.dart';
import 'views/product_profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PPM Sesi 2',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
      ),
      home: ProductProfilePage(
        student: StudentProfile.defaultStudent(),
        product: ProductItem.sample(),
      ),
    );
  }
}
