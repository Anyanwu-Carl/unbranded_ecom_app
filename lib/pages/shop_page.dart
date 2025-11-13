import 'package:ecom_shop/components/my_drawer.dart';
import 'package:ecom_shop/components/my_product_tile.dart';
import 'package:ecom_shop/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ACCESS PRODUCTS IN SHOP
    final products = context.watch<Shop>().shop;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("SHOP PAGE"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart_page'),
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: ListView(
        children: [
          // SHOP TITLE
          const SizedBox(height: 30),
          // SHOP SUBTITLE
          Center(
            child: Text(
              "Pick from a selected list of premium products.",
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
          ),
          // PRODUCT LIST
          SizedBox(
            height: 550,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(15.0),
              itemCount: products.length,
              itemBuilder: (context, index) {
                // GET EACH INDIVIDUAL PRODUCT FROM SHOP
                final product = products[index];

                // RETURN AS A PRODUCT TILE IN UI
                return MyProductTile(product: product);
              },
            ),
          ),
        ],
      ),
    );
  }
}
