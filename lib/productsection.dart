import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:e_commerce/productDetail.dart';
import 'package:e_commerce/productGradview.dart';
import 'package:flutter/material.dart';

class Product extends StatefulWidget {
  Product({super.key});

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  List product = [];
  Future<void> getproducts() async {
    final Dio dio = Dio();
    final response = await dio.get('https://dummyjson.com/products');
    List myproduct = response.data["products"];
    product = myproduct;
    setState(() {});
    log(product.length.toString());
  }

  @override
  void initState() {
    super.initState();
    getproducts();
  }

  Widget build(BuildContext context) {
    return Expanded(
      flex: 5,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Featured",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "see all",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2563EB),
                  ),
                ),
              ),
            ],
          ),
          Expanded(flex: 5, child: productgradeview(product: product)),
        ],
      ),
    );
  }
}
