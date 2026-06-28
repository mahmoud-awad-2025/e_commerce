import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:e_commerce/categorysection.dart';
import 'package:e_commerce/productsection.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leadingWidth: 200,

        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Good morning 👋"),
              SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                  children: [
                    TextSpan(
                      text: "NOVA",
                      style: TextStyle(color: Colors.blue),
                    ),
                    // SizedBox(width: 10),
                    TextSpan(
                      text: "  Store",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ;
            },
            icon: Icon(Icons.notifications),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_bag)),
          CircleAvatar(
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=3"),
          ),
          SizedBox(width: 30),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xffF9FAFB),
                  hintText: "Search phone,laptops,more...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),

                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              SizedBox(height: 20),
              Category(),

              Product(),
            ],
          ),
        ),
      ),
    );
  }
}
