import 'package:flutter/material.dart';

class details extends StatelessWidget {
  const details({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 270,
                    child: Image.asset(
                      "assets/images/Product.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 206, 206, 193),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          //Navigator.pop(context);
                        },
                      ),
                    ),
                  ),

                  Positioned(
                    top: 20,
                    right: 70,
                    child: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 206, 206, 193),
                      child: IconButton(
                        icon: Icon(
                          Icons.favorite_border,
                          size: 25,
                          color: Colors.black,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ),

                  Positioned(
                    top: 20,
                    right: 20,
                    child: CircleAvatar(
                      backgroundColor: Color.fromARGB(255, 206, 206, 193),
                      child: IconButton(
                        icon: Icon(Icons.share, size: 25, color: Colors.black),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dolce & Gabbana",
                      style: TextStyle(
                        color: Color(0xff9CA3AF),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Dolce Shine Eau de",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff111827),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 18),
                        Icon(Icons.star, color: Colors.orange, size: 18),
                        Icon(Icons.star, color: Colors.orange, size: 18),
                        Icon(Icons.star, color: Colors.orange, size: 18),

                        SizedBox(width: 8),

                        Text(
                          "4.0",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(width: 6),

                        Text(
                          "(3 reviews)",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "\$69.56",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),

                        SizedBox(width: 8),

                        Text(
                          "\$69.99",
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Color(0xff9CA3AF),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(width: 8),

                        Text(
                          "Save \$0.43",
                          style: TextStyle(
                            color: Color(0xff22C55E),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Text(
                      "Description",
                      style: TextStyle(
                        color: Color(0xff111827),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 11),
                    Text(
                      '''Dolce Shine by Dolce & Gabbana is a vibrant and
fruity fragrance, featuring notes of mango, jasmine,
and blonde woods. It's a joyful and youthful scent.''',
                      style: TextStyle(
                        color: Color(0xff4B5563),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
