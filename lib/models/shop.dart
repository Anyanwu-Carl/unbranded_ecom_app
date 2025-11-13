import 'package:ecom_shop/models/product_page.dart';
import 'package:flutter/widgets.dart';

class Shop extends ChangeNotifier {
  // PRODUCTS FOR SALE
  final List<Product> _shop = [
    // PRODUCT 1
    Product(
      name: "UNBRANDED BOOTS",
      price: "99.99",
      description: "Item description...",
      imagepath: 'assets/images/female_shoe.jfif',
    ),
    // PRODUCT 2
    Product(
      name: "UNBRANDED SHADES",
      price: "99.99",
      description: "Item description...",
      imagepath: 'assets/images/glasses.jfif',
    ),
    // PRODUCT 3
    Product(
      name: "UNBRANDED HOODIES",
      price: "99.99",
      description: "Item description...",
      imagepath: 'assets/images/hoodie.jfif',
    ),
    // PRODUCT 4
    Product(
      name: "UNBRANDED COLD WRIST",
      price: "99.99",
      description: "Item description...",
      imagepath: 'assets/images/watch1.jfif',
    ),
  ];

  // USER CART
  List<Product> _cart = [];

  // GET PRODUCT LIST
  List<Product> get shop => _shop;

  // GET USER CART
  List<Product> get cart => _cart;

  // ADD ITEM TO CART
  void addToCart(Product item) {
    _cart.add(item);
    notifyListeners();
  }

  // REMOVE ITEM FROM CART
  void removeFromCart(Product item) {
    _cart.remove(item);
    notifyListeners();
  }
}
