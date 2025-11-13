import 'package:ecom_shop/components/my_button.dart';
import 'package:ecom_shop/models/product_page.dart';
import 'package:ecom_shop/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    // REMOVE ITEM
    void removeItemFromCart(BuildContext context, Product product) {
      // SHOW DIALOG BOX TO ASK USER IF THEY WANT TO REMOVE CART
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text("Remove item from cart?"),
          actions: [
            // CANCEL BUTTON
            MaterialButton(
              onPressed: () => Navigator.pop(context),
              child: Text("No"),
            ),
            // CONFIRMATION BUTTON
            MaterialButton(
              onPressed: () {
                // POP DIALOG BOX
                Navigator.pop(context);

                // REMOVE ITEM FROM LIST
                context.read<Shop>().removeFromCart(product);
              },
              child: Text("Yes"),
            ),
          ],
        ),
      );
    }

    // PAY BUTTON
    void payButtonPressed(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text("Do you want to checkout?"),
          actions: [
            // CANCEL BUTTON
            MaterialButton(
              onPressed: () => Navigator.pop(context),
              child: Text("No"),
            ),

            // CONFIRMATION BUTTON
            MaterialButton(
              onPressed: () {
                // POP ALERT DIALOG
                Navigator.pop(context);

                // PROCEED BUTTON
                context.read<Shop>();
              },
              child: Text("Yes"),
            ),
          ],
        ),
      );
    }

    // GET ACCESS TO CART
    final cart = context.watch<Shop>().cart;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("CART PAGE"),
        centerTitle: true,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        children: [
          // CART LIST
          Expanded(
            child: cart.isEmpty
                ? Center(child: Text("Your cart is empty"))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      // GET INDIVIDUAL ITEM IN CART
                      final item = cart[index];

                      // RETURN AS A CART TILE UI
                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text(item.price.toString()),
                        trailing: IconButton(
                          onPressed: () {
                            removeItemFromCart(context, item);
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Theme.of(context).colorScheme.inversePrimary,
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // PAY BUTTON
          Padding(
            padding: const EdgeInsets.all(50.0),
            child: MyButton(
              onTap: () => payButtonPressed(context),
              child: Text(
                "PAY NOW",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
