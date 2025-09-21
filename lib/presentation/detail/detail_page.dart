import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class DetailPage extends StatelessWidget {
  final String name;
  final String category;
  final int price;

  const DetailPage({
    super.key,
    required this.name,
    required this.category,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("상품 상세")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("상품명: $name", style: const TextStyle(fontSize: 20)),
            Text("카테고리: $category", style: const TextStyle(fontSize: 18)),
            Text("가격: $price 원", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
