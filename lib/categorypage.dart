import 'dart:developer';

import 'package:dio/dio.dart' show Dio;
import 'package:e_commerce/productGradview.dart';
import 'package:e_commerce/productsection.dart';
import 'package:flutter/material.dart';

class cate extends StatefulWidget {
  cate({super.key, required this.catname});
  final String catname;

  @override
  State<cate> createState() => _cateState();
}

class _cateState extends State<cate> {
  // List product = [];
  List product = [];
  Future<void> getproductsBycat() async {
    final Dio dio = Dio();
    final response = await dio.get(
      'https://dummyjson.com/products/category/${widget.catname}',
    );
    List myproduct = response.data["products"];
    product = myproduct;
    setState(() {});
    log(product.length.toString());
  }

  @override
  void initState() {
    super.initState();
    getproductsBycat();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            iconSize: 30,
            color: Color(0xffFFFFFF),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 20,
              color: Color(0xff0F172A),
            ),
          ),
          title: Text(
            widget.catname,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xff0F172A),
            ),
          ),
        ),
        body: productgradeview(product: product),
      ),
    );
  }
}
