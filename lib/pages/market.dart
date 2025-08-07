import 'package:epo_design/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:epo_design/state/cart_provider.dart'; // adjust path as needed
import 'cart_page.dart'; // path to cart page

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}
bool isSearching = false;
class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String searchQuery = '';

  final List<Product> allProducts = [
    Product(
      id: '1',
      name: 'Organic Baby Spinach',
      description: 'Fresh, tender baby spinach leaves grown in our vertical farms',
      price: 4.99,
      rating: 4.9,
      reviewCount: 234,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '2',
      name: 'Premium Basil',
      description: 'Aromatic fresh basil perfect for cooking',
      price: 3.49,
      rating: 4.8,
      reviewCount: 189,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '3',
      name: 'Heirloom Cherry Tomatoes',
      description: 'Sweet and juicy organic cherry tomatoes',
      price: 5.29,
      rating: 4.7,
      reviewCount: 142,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '4',
      name: 'Organic Microgreens Mix',
      description: 'A nutrient-rich blend of microgreens',
      price: 6.99,
      rating: 4.8,
      reviewCount: 176,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '5',
      name: 'Hydroponic Romaine Lettuce',
      description: 'Crisp romaine lettuce grown hydroponically',
      price: 2.99,
      rating: 4.6,
      reviewCount: 98,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '6',
      name: 'Organic Mint Leaves',
      description: 'Cool and refreshing organic mint leaves',
      price: 1.99,
      rating: 4.9,
      reviewCount: 212,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
    Product(
      id: '7',
      name: 'Vertical Farm Kale',
      description: 'Highly nutritious kale grown in controlled environments',
      price: 3.75,
      rating: 4.7,
      reviewCount: 156,
      imageUrl: '',
      inStock: true,
      isOrganic: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter products based on search query
    final filteredProducts = allProducts
        .where((product) => product.name.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF507d54),
      appBar: AppBar(
  backgroundColor: const Color(0xFF507d54),
  elevation: 0,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () => Navigator.pop(context),
  ),
  title: isSearching
      ? TextField(
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          decoration: const InputDecoration(
            hintText: 'Search plants...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
        )
      : const Text(
          'Marketplace',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
  centerTitle: true,
  actions: [
    IconButton(
      icon: Icon(
        isSearching ? Icons.close : Icons.search,
        color: Colors.white,
      ),
      onPressed: () {
        setState(() {
          isSearching = !isSearching;
          searchQuery = '';
        });
      },
    ),
  ],
),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24.0),
                          child: _buildProductCard(filteredProducts[index], context),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home');
              break;
            case 1:
              Navigator.pushNamed(context, '/cart');
              break;
            case 2:
              Navigator.pushNamed(context, '/carbonTrades');
              break;
            case 3:
              Navigator.pushNamed(context, '/iot');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.currency_bitcoin), label: 'Trades'),
          BottomNavigationBarItem(icon: Icon(Icons.sensors), label: 'IoT'),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF507d54),
        unselectedItemColor: Color(0xFF507d54),
        selectedLabelStyle: TextStyle(
          color: Color(0xFF507d54),
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          color: Color(0xFF507d54),
        ),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }


  Widget _buildProductCard(Product product, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white, // Changed background to white
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Product Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF507d54).withOpacity(0.1), // subtle green tint
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              product.name.toLowerCase().contains('spinach')
                  ? Icons.eco
                  : Icons.local_florist,
              size: 40,
              color: const Color(0xFF507d54), // green icon
            ),
          ),

          const SizedBox(height: 16),

          // Organic Badge
          if (product.isOrganic)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.eco,
                  size: 16,
                  color: Color(0xFF388E3C), // deeper green
                ),
                SizedBox(width: 4),
                Text(
                  'Organic',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF388E3C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

          const SizedBox(height: 12),

          // Product Name
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF507d54), // green text
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // Product Description
          Text(
            product.description,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF388E3C), // darker green for description
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          // Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Stars
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < product.rating.floor()
                        ? Icons.star
                        : (index < product.rating)
                        ? Icons.star_half
                        : Icons.star_border,
                    color: Colors.orange, // orange stars
                    size: 20,
                  );
                }),
              ),
              const SizedBox(width: 8),
              Text(
                '${product.rating}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF507d54), // green
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '(${product.reviewCount})',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF388E3C), // green
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Price and Stock Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF388E3C), // green price
                    ),
                  ),
                  const Text(
                    'per 200g',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF507d54), // green
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF507d54).withOpacity(0.1), // subtle green
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'In Stock',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF388E3C), // green
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Add to Cart Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {
                // Add to cart using provider
                Provider.of<CartProvider>(context, listen: false).addToCart(
                  product.name,
                  product.price,
                );

                // Show feedback
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} added to cart'),
                    backgroundColor: const Color(0xFF507d54), // green
                  ),
                );

                // Navigate to Cart Page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CartPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF507d54), // green button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(
                Icons.shopping_cart,
                color: Colors.white,
              ),
              label: const Text(
                'Add to Cart',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
