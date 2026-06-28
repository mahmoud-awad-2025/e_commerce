import 'dart:developer';

import 'package:dio/dio.dart' show Dio;
import 'package:e_commerce/categorypage.dart';
import 'package:e_commerce/productsection.dart';
import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  /*List<String> categories = [
    "Beauty",
    "Fragrances",
    "phone",
    "laptop",
    "android",
    "Iphone",
  ];*/
  @override
  initState() {
    super.initState();
    getcategoeies();
  }

  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Categories",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
        ),

        SizedBox(height: 20),
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: catrgories.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  log(catrgories[index]['name']);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          cate(catname: catrgories[index]['name']),
                    ),
                  );
                },
                child: Container(
                  margin: EdgeInsets.only(right: 20),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Color(0xffFFFFFF),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Color(0xffF3F4F6)),
                  ),
                  child: Text(
                    catrgories[index]['name'],
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List catrgories = [];

  Future<void> getcategoeies() async {
    final Dio dio = Dio();
    final response = await dio.get('https://dummyjson.com/products/categories');
    List mycategories = response.data;
    catrgories = mycategories;
    setState(() {});
    // log(catrgories.length.toString());
  }
}
