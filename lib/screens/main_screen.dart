import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quikbuy/models/category_model.dart';
import 'package:quikbuy/models/product_model.dart';

import 'package:quikbuy/provider/category_provider.dart';
import 'package:quikbuy/provider/product_provider.dart';

import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // final List<Map<String, dynamic>> categories = [
  //   {"icon": Icons.shirt},
  //   {"icon": Icons.chair},
  //   { "icon": Icons.laptop},
  //   { "icon": Icons.tablet_android},
  //   {"icon": Icons.watch},
  // ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CategoryProvider>().loadCategories(limit: 4);

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          /// 🔹 Sliver App Bar
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: Colors.white,
            elevation: 1,
            title: const Text(
              "QuickBuy",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),

            bottom: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: _searchBar(),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 Categories Section
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: Consumer<CategoryProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (provider.categories.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text("No categories found")),
                  );
                }

                return SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final category = provider.categories[index];
                    return _categoryItem(category);
                  }, childCount: provider.categories.length),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.9,
                  ),
                );
              },
            ),
          ),

         SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recommended for you",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        Consumer<ProductProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.products.isEmpty) {
              return const Text("Select a category to see products");
            }

            return SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: provider.products.length,
                itemBuilder: (context, index) {
                  final product = provider.products[index];
                  return _productCard(product);
                },
              ),
            );
          },
        ),
      ],
    ),
  ),
)

,
        ],
      ),
    );
  }
  Widget _productCard(ProductModel product) {
  return Container(
    width: 140,
    margin: const EdgeInsets.only(right: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade200,
          ),
          child: Image.network(
            product.image,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.image_not_supported),
          ),
        ),
        const SizedBox(height: 6),
        Text(product.name, maxLines: 1),
        Text("₹${product.price}",
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
}


  /// 🔍 Search Bar
  Widget _searchBar() {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Search products",
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
 Widget _categoryItem(CategoryModel category) {
  return GestureDetector(
   onTap: () async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("accessToken");
  if (token == null) return;

  context.read<ProductProvider>().fetchByCategory(
        category.id,
        token,
      );
},

    child: Column(
      children: [
        Container(
          height: 45,
          width: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black,
          ),
          child: const Icon(Icons.style,color: Colors.white,),
        ),
        const SizedBox(height: 6),
        Text(category.name, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}


}
