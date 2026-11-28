import 'package:flutter/material.dart';
import '../models/student_profile.dart';
import '../models/product_item.dart';
import 'widgets/student_profile_card.dart';
import 'widgets/product_card.dart';

class ProductProfilePage extends StatelessWidget {
  final StudentProfile student;
  final ProductItem product;

  const ProductProfilePage({super.key, required this.student, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PPM Sesi 2 - ${student.name} (${student.nim})'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StudentProfileCard(profile: student),
            const SizedBox(height: 12),
            ProductCard(product: product),
          ],
        ),
      ),
    );
  }
}
