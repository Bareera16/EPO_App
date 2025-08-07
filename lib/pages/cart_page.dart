import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_provider.dart';
import 'checkout_page.dart';

// Import AppColors from main.dart
class AppColors {
  static const Color primary = Color(0xFF181F2A);
  static const Color accentGreen = Color(0xFF1FE374);
  static const Color secondaryGreen = Color(0xFF2DE38A);
  static const Color cardBackground = Color(0xFF232B39);
  static const Color whiteText = Color(0xFFFFFFFF);
  static const Color mutedText = Color(0xFFB0B8C1);
  static const Color buttonActive = Color(0xFF14C97B);
  static const Color yellowStar = Color(0xFFFFD600);
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF507d54), // Changed from AppColors.primary
      appBar: AppBar(
        title: const Text(
          'Shopping Cart',
          style: TextStyle(color: AppColors.whiteText),
        ),
        backgroundColor: const Color(0xFF507d54), // Changed from AppColors.primary
        foregroundColor: AppColors.whiteText,
        elevation: 0,
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              if (cart.items.isNotEmpty) {
                return TextButton.icon(
                  onPressed: () {
                    _showClearCartDialog(context);
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.white), // Changed from Colors.red
                  label: const Text(
                    'Clear',
                    style: TextStyle(color: Colors.white), // Changed from Colors.red
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Consumer<CartProvider>(
            builder: (context, cart, child) {
              if (cart.items.isEmpty) {
                return _buildEmptyCart();
              }
              return _buildCartContent(cart);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_cart_outlined,
              size: 60,
              color: const Color(0xFF507d54),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Your cart is empty',
            style: TextStyle(
              color: AppColors.whiteText,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Add some products to get started!',
            style: TextStyle(
              color: AppColors.mutedText,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/ecommerce');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:  Colors.white,
              foregroundColor: Color(0xFF507d54),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.shopping_bag, color: Color(0xFF507d54)),
            label: const Text(
              'Browse Products',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF507d54)
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent(CartProvider cart) {
    return Column(
      children: [
        // Cart items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return _buildCartItem(item, cart);
            },
          ),
        ),
        
        // Order summary and checkout button
        _buildOrderSummary(cart),
      ],
    );
  }

  Widget _buildCartItem(CartItem item, CartProvider cart) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // Changed from AppColors.cardBackground
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Product icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Color(0xff507d54),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.eco,
              color: Colors.white, // Changed from AppColors.accentGreen
              size: 30,
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Color(0xFF507d54), // Changed from AppColors.whiteText
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Color(0xFF507d54), // Changed from AppColors.accentGreen
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          
          // Quantity controls
          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      cart.decreaseQuantity(item.name);
                    },
                    icon: const Icon(
                      Icons.remove_circle_outline,
                      color: AppColors.accentGreen,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.accentGreen.withOpacity(0.1),
                      shape: const CircleBorder(),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Text(
                      '${item.quantity}',
                      style: const TextStyle(
                        color: Color(0xFF507d54), // Changed from AppColors.whiteText
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      cart.increaseQuantity(item.name);
                    },
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: AppColors.accentGreen,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.accentGreen.withOpacity(0.1),
                      shape: const CircleBorder(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.whiteText
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(width: 8),
          
          // Remove button
          IconButton(
            onPressed: () {
              cart.removeItem(item.name);
            },
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.red.withOpacity(0.1),
              shape: const CircleBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(CartProvider cart) {
    final subtotal = cart.totalPrice;
    final deliveryFee = 5.0;
    final tax = subtotal * 0.1;
    final total = subtotal + deliveryFee + tax;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, // Changed from AppColors.cardBackground
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Order summary
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Subtotal',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.mutedText
                  fontSize: 16,
                ),
              ),
              Text(
                '\$${subtotal.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.whiteText
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery Fee',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.mutedText
                  fontSize: 16,
                ),
              ),
              Text(
                '\$${deliveryFee.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.whiteText
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tax (10%)',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.mutedText
                  fontSize: 16,
                ),
              ),
              Text(
                '\$${tax.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFF507d54), // Changed from AppColors.whiteText
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(color: AppColors.mutedText, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  color: const Color(0xFF507d54),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Color(0xFF507d54),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Place Order button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CheckoutPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF507d54), // Changed from AppColors.accentGreen
                foregroundColor: Colors.white, // Changed from AppColors.primary
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.shopping_cart_checkout, color: Colors.white), // Explicitly set to white
              label: const Text(
                'Place Order',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // Changed from implicit AppColors.primary
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showClearCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(
            'Clear Cart',
            style: TextStyle(
              color: AppColors.whiteText,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to remove all items from your cart?',
            style: TextStyle(
              color: AppColors.mutedText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.mutedText),
              ),
            ),
            TextButton(
              onPressed: () {
                final cart = Provider.of<CartProvider>(context, listen: false);
                cart.clearCart();
                Navigator.of(context).pop();
              },
              child: Text(
                'Clear',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}