import 'package:ecom_shop/components/my_list_tile.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              // DRAWER HEADER --> LOGO
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.shopping_bag,
                    size: 72,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ),
              const SizedBox(height: 25.0),

              //SHOP TILE
              MyListTile(
                text: "SHOP",
                icon: Icons.home,
                onTap: () => Navigator.pop(context),
              ),
              // CART TILE
              MyListTile(
                text: "CART",
                icon: Icons.shopping_cart,
                onTap: () => Navigator.pushNamed(context, '/cart_page'),
              ),
            ],
          ),

          // EXIT TILE
          Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: MyListTile(
              text: "EXIT",
              icon: Icons.logout,
              onTap: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/intro_page',
                (route) => false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
