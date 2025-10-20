import 'package:e_commerce/models/my_product.dart';
import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Text(
            'Our Products',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildProductCategory(index: 0, name: "All Products"),
              _buildProductCategory(index: 1, name: "Clothes"),
              _buildProductCategory(index: 2, name: "Shoes"),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(child: isSelected == 0 ? _buildAllProducts() : isSelected == 1 ? _buildClothesProducts() : _buildSneakerProducts()),
        ],
      ),
    );
  }

  _buildProductCategory({required int index, required String name}) =>
      GestureDetector(
        onTap: () => setState(() => isSelected = index),
        child: Container(
          width: 100,
          height: 40,
          margin: const EdgeInsets.only(top: 10, right: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected == index ? Colors.red : Colors.red.shade300,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(name, style: const TextStyle(color: Colors.white)),
        ),
      );

  _buildAllProducts() => GridView.builder(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: (100 / 140),
    ),
    scrollDirection: Axis.vertical,
    itemCount: MyProducts.allProducts.length,
    itemBuilder: (context, index) {
      final allProduct = MyProducts.allProducts[index];
      return GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(product: allProduct), 
          ),
        ),
        child: ProductCard(product: allProduct),
      );
    },
  );

  _buildClothesProducts() => GridView.builder(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: (100 / 140),
    ),
    scrollDirection: Axis.vertical,
    itemCount: MyProducts.jacketList.length,
    itemBuilder: (context, index) {
      final jacketList = MyProducts.jacketList[index];
      return GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(product: jacketList),
          ),
        ),
        child: ProductCard(product: jacketList),
      );
    },
  );

  _buildSneakerProducts() => GridView.builder(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: (100 / 140),
    ),
    scrollDirection: Axis.vertical,
    itemCount: MyProducts.sneakerList.length,
    itemBuilder: (context, index) {
      final sneakerList = MyProducts.sneakerList[index];
      return GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(product: sneakerList), 
          ),
        ),
        child: ProductCard(product: sneakerList),
      );
    },
  );
}
