import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Product {
  final int id;
  final String name;
  final double price;
  final String category;
  final String imagePath;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imagePath,
    required this.description,
  });
}

const List<Product> products = [
  Product(
    id: 1,
    name: "Curry White",
    price: 7500,
    category: "Basketball",
    imagePath: "assets/images/shoe1.png",
    description: "Lightweight basketball shoe.",
  ),
  Product(
    id: 2,
    name: "Curry Purple",
    price: 8000,
    category: "Basketball",
    imagePath: "assets/images/shoe2.png",
    description: "Stylish purple edition.",
  ),
  Product(
    id: 3,
    name: "UA Elite",
    price: 7800,
    category: "Basketball",
    imagePath: "assets/images/shoe3.png",
    description: "High-performance court shoe.",
  ),
  Product(
    id: 4,
    name: "Curry Gray",
    price: 7200,
    category: "Basketball",
    imagePath: "assets/images/shoe4.png",
    description: "Comfortable everyday shoe.",
  ),
  Product(
    id: 5,
    name: "Curry Red",
    price: 8200,
    category: "Basketball",
    imagePath: "assets/images/shoe5.png",
    description: "Bold red design.",
  ),
  Product(
    id: 6,
    name: "Curry Blue",
    price: 8300,
    category: "Basketball",
    imagePath: "assets/images/shoe6.png",
    description: "Blue colorway with great grip.",
  ),
  Product(
    id: 7,
    name: "Curry White Black",
    price: 8500,
    category: "Basketball",
    imagePath: "assets/images/shoe7.png",
    description: "Premium Curry performance shoe.",
  ),
];

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.light;

void toggleTheme() {
  setState(() {
    themeMode =
     themeMode == ThemeMode.light
     ? ThemeMode.dark
     : ThemeMode.light;
    });
  }

  @override
Widget build(BuildContext context) {
  return MaterialApp(
   debugShowCheckedModeBanner: false,
    themeMode: themeMode,
    theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
  ),
),
  darkTheme: ThemeData(
   colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue,
     brightness: Brightness.dark,
  ),
),
 home: CatalogPage(
  onToggleTheme: toggleTheme,
     ),
  );
}
}

class CatalogPage extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const CatalogPage({
    super.key,
    required this.onToggleTheme,
  });

  @override
Widget build(BuildContext context) {
 return Scaffold(
  appBar: AppBar(
   title: const Text("Curry Shoe Catalog"),
   actions: [
    IconButton(
    tooltip: "Toggle Theme",
    icon: const Icon(Icons.dark_mode),
    onPressed: onToggleTheme,
   ),
  ],
),
body: LayoutBuilder(
 builder: (context, constraints) {
   final w = constraints.maxWidth;

if (w < 600) {
 return ListView.builder(
  itemCount: products.length,
  itemBuilder: (context, index) {
  final product = products[index];

return ListTile(
  leading: Image.asset(
  product.imagePath,
   width: 60,
    semanticLabel: product.name,
),
title: Text(product.name),
  subtitle:
   Text("₱${product.price.toStringAsFixed(0)}"),
     onTap: () {
   Navigator.push(
     context,
   MaterialPageRoute(
     builder:
  (_) => ProductDetailPage(
   product: product,
            ),
           ),
         );
        },
       );
     },
   );
 }

return GridView.builder(
  padding: const EdgeInsets.all(12),
   itemCount: products.length,
    gridDelegate:
  SliverGridDelegateWithFixedCrossAxisCount(
   crossAxisCount: w < 840 ? 2 : 3,
    crossAxisSpacing: 12,
     mainAxisSpacing: 12,
      childAspectRatio: 0.8,
),
itemBuilder: (context, index) {
 final product = products[index];

return InkWell(
  onTap: () {
   Navigator.push(
    context,
  MaterialPageRoute(
   builder:
    (_) => ProductDetailPage(
     product: product,
      ),
    ),
  );
},
  child: Card(
   child: Column(
    children: [
      AspectRatio(
    aspectRatio: 1.2,
     child: Image.asset(
      product.imagePath,
       fit: BoxFit.cover,
        semanticLabel: product.name,
  ),
),
Padding(
  padding: const EdgeInsets.all(8),
    child: Text(
     product.name,
      style: const TextStyle(
       fontWeight: FontWeight.bold,
    ),
  ),
),
Text(
 "₱${product.price.toStringAsFixed(0)}",
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({
    super.key,
    required this.product,
  });

@override
Widget build(BuildContext context) {
 return Scaffold(
  appBar: AppBar(
  title: Text(product.name),
),
 body: SingleChildScrollView(
  child: Column(
   children: [
    Image.asset(
     product.imagePath,
      semanticLabel: product.name,
),
const SizedBox(height: 16),

Text(
  product.name,
   style:
    Theme.of(context).textTheme.headlineSmall,
),

const SizedBox(height: 10),

Chip(
  label: Text(product.category),
),

const SizedBox(height: 10),

Text(
   "₱${product.price.toStringAsFixed(0)}",
     style: const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
   ),
),

Padding(
  padding: const EdgeInsets.all(16),
  child: Text(
   product.description,
  textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}