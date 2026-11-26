import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_assets.dart';
import 'package:otlob/models/product_model.dart';

class ProductDetailsBody extends StatelessWidget {
  const ProductDetailsBody({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          product.title ?? '',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Image.asset(
              AppAssets.star,
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 6),
            Text(
              product.rating?.toString() ?? '',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            const SizedBox(width: 30),
            Image.asset(
              AppAssets.shoppingBag,
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 6),
            Text(
              product.stock?.toString() ?? '',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Text(
          product.description ?? '',
          style: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Colors.black87,
          ),
        ),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }
}
