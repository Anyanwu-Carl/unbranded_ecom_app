import 'package:ecom_shop/models/product_page.dart';
import 'package:ecom_shop/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyProductTile extends StatelessWidget {
  final Product product;
  const MyProductTile({super.key, required this.product});

  // ADD CART TO BUTTON PRESSED
  void addToCart(BuildContext context) {
    // SHOW A DIALOG BOX TO ASK USERS TO CONFIRM IF THEY WANT TO ADD ITEM TO CART
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Add item to cart?"),
        actions: [
          // CANCEL BUTTON
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          // YES BUTTON
          MaterialButton(
            onPressed: () {
              // POP DIALOG BOX
              Navigator.pop(context);

              // ADD TO CART
              context.read<Shop>().addToCart(product);
            },
            child: Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(15),
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PRODUCT IMAGE
              AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  padding: EdgeInsets.all(25.0),
                  width: double.infinity,
                  child: Image.asset(product.imagepath),
                ),
              ),

              const SizedBox(height: 25.0),
              // PRODUCT NAME
              Text(
                product.name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              // PRODUCT DESCRPTION
              Text(
                product.description,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
            ],
          ),

          // PRODUCT PRICE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$' + product.price.toString()),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: IconButton(
                  onPressed: () {
                    addToCart(context);
                  },
                  icon: Icon(Icons.add),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
