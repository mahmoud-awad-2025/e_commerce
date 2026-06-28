import 'package:e_commerce/productDetail.dart';
import 'package:flutter/material.dart';

class productgradeview extends StatelessWidget {
  productgradeview({super.key, required this.product});
  List product = [];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: product.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 0.54,
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        double priceAftercout =
            product[index]['price'] -
            (product[index]['price'] *
                product[index]['discountPercentage'] /
                100);
        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => details()),
          ),
          child: Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.network(
                    product[index]['thumbnail'],
                    height: 150,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    spacing: 5,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product[index]["brand"] ?? "Nobrand",
                        style: TextStyle(fontSize: 9),
                      ),
                      Text(
                        product[index]["description"],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Icon(Icons.star, color: Colors.orange),
                          Text(product[index]['rating'].toString()),
                        ],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            '\$${priceAftercout.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '\$9.99',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
