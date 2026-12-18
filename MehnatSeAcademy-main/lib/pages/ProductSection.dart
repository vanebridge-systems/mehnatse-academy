import 'package:flutter/material.dart';
import 'package:mehnatse_product/models/course/Course.dart';

class ProductItem extends StatelessWidget {
  final Course product;

  const ProductItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.network(
            product.image,
            width: 180,
            height: 130,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 15),

        Expanded(
          child: Text(
            product.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [

            Text(
              "₹${product.price.toStringAsFixed(0)}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            // Text(
            //   "₹${product.oldPrice.toStringAsFixed(0)}",
            //   style: const TextStyle(
            //     color: Colors.grey,
            //     decoration: TextDecoration.lineThrough,
            //   ),
            // ),
          ],
        ),
      ],
    );
  }
}