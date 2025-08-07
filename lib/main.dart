import 'package:epo_design/pages/startup.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:epo_design/pages/iot_page.dart';
import 'pages/market.dart'; // ProductDetailScreen is in this file
import 'state/cart_provider.dart';
import 'providers/plant_provider.dart';
import 'widgets/scale_on_tap.dart';
import 'package:fl_chart/fl_chart.dart';
import 'auth/signin_screen.dart';
import 'auth/signup_screen.dart';
import 'providers/auth_provider.dart';
import 'pages/carbon_trades_dashboard.dart'; // Added import for CarbonTradesDashboard
import 'pages/profile_screen.dart';
import 'pages/cart_page.dart'; // Added import for CartPage
import 'pages/checkout_page.dart'; // Added import for CheckoutPage

class AppColors {
  static const Color primary = Color(0xFF507d54);
  static const Color accentGreen = Color(0xFF1FE374);
  static const Color secondaryGreen = Color(0xFF2DE38A);
  static const Color cardBackground = Colors.white;
  static const Color whiteText = Color(0xFF507d54);
  static const Color mutedText = Color(0xFFB0B8C1);
  static const Color buttonActive = Color(0xFF14C97B);
  static const Color yellowStar = Color(0xFFFFD600);
  static const Color forgotPassword = Color(0xFF507d54);
}

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PlantProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()), // Add AuthProvider
      ],
      child: const EpoApp(),
    ),
  );
}

class EpoApp extends StatelessWidget {
  const EpoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EPO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.primary,
        primaryColor: AppColors.accentGreen,
        cardColor: AppColors.cardBackground,
        colorScheme: const ColorScheme(
          brightness: Brightness.dark,
          primary: AppColors.accentGreen,
          onPrimary: AppColors.whiteText,
          secondary: AppColors.secondaryGreen,
          onSecondary: AppColors.whiteText,
          error: Colors.red,
          onError: AppColors.whiteText,
          surface: AppColors.cardBackground,
          onSurface: AppColors.whiteText,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: AppColors.whiteText),
          bodyMedium: TextStyle(color: AppColors.mutedText),
          headlineMedium: TextStyle(color: AppColors.accentGreen, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(color: AppColors.whiteText, fontWeight: FontWeight.bold),
          labelLarge: TextStyle(color: AppColors.whiteText),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.whiteText,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(), // Set SplashScreen as initial screen
      routes: {
        '/ecommerce': (_) => const ProductDetailScreen(),
        '/cart': (_) => const CartPage(),
        '/checkout': (_) => const CheckoutPage(),
        '/carbonTrades': (_) => const CarbonTradesDashboard(),
        '/iot': (_) => const WelcomeIoTScreen(),
        '/signup': (_) => const SignUpScreen(),
        '/signin': (_) => const SignInScreen(),
        '/home': (_) => const HomePage(role: 'user'),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  final String role;
  const HomePage({super.key, required this.role});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  int _selectedBottomIndex = 0;
  late AnimationController _logoController;
  final int _pressedButton = -1; // -1 means none pressed
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  Color _buttonColor(int idx, Color normal, Color pressed) => _pressedButton == idx ? pressed : normal;

  IconData _plantIcon(String name) {
    switch (name.toLowerCase()) {
      case 'organic baby spinach':
        return Icons.eco;
      case 'premium basil':
        return Icons.spa;
      case 'mixed micro greens':
        return Icons.grass;
      case 'butter lettuce':
        return Icons.local_florist;
      case 'fresh cilantro':
        return Icons.park;
      case 'arugula mix':
        return Icons.eco_outlined;
      default:
        return Icons.local_florist;
    }
  }

  Color _plantIconColor(String name) {
    switch (name.toLowerCase()) {
      case 'organic baby spinach':
        return Colors.green;
      case 'premium basil':
        return Colors.lightGreen;
      case 'mixed micro greens':
        return Colors.teal;
      case 'butter lettuce':
        return Colors.lime;
      case 'fresh cilantro':
        return Colors.greenAccent;
      case 'arugula mix':
        return Colors.deepPurpleAccent;
      default:
        return AppColors.accentGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget bodyContent;
    switch (_selectedBottomIndex) {
      case 0:
        bodyContent = ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ── Animated Centered Logo ──
            const SizedBox(height: 15),
            LayoutBuilder(
              builder: (context, constraints) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
                  child: Center(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accentGreen.withOpacity(0.3),
                            blurRadius: 24,
                            spreadRadius: 4,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border.all(
                          color: AppColors.accentGreen,
                          width: 5,
                        ),
                        color: AppColors.primary,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/logo.jpeg',
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            // ── App Description ──
            Card(
              color: AppColors.cardBackground,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
  'Growing the future vertically',
  style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: AppColors.forgotPassword),
),
                    const SizedBox(height: 8),
                    Text(
                      'Revolutionary vertical farming solutions that produce 10x more food using 95% less water, while eliminating pesticides and reducing carbon footprint by 80%.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // ── Plant List ──
            Text('Featured Plants', style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Colors.white)),
            const SizedBox(height: 8),
            Consumer<PlantProvider>(
              builder: (context, plantProvider, _) => Column(
                children: plantProvider.plants.map((plant) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    color: AppColors.cardBackground,
                    child: ListTile(
                      leading: Icon(
                        _plantIcon(plant.name),
                        color: _plantIconColor(plant.name),
                        size: 32,
                      ),
                      title: Text(
                        plant.name,
                        style: const TextStyle(color: AppColors.whiteText, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        plant.desc,
                        style: const TextStyle(color: AppColors.whiteText),
                      ),
                    ),
                  ),
                )).toList(),
              ),
            ),
            // ── Buy Plants Button ──
            Center(
              child: AnimatedButton(
                onTap: () {
                  final plantProvider = Provider.of<PlantProvider>(context, listen: false);
                  final cartProvider = Provider.of<CartProvider>(context, listen: false);
                  for (final plant in plantProvider.plants) {
                    if (!cartProvider.items.any((item) => item.name == plant.name)) {
                      cartProvider.addToCart(plant.name, plant.price);
                    }
                  }
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
                icon: const Icon(Icons.shopping_bag, color: AppColors.forgotPassword, size: 24),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(140, 48),
                  backgroundColor: _isPressed ? AppColors.forgotPassword.withOpacity(0.8) : Colors.white,
                  foregroundColor: AppColors.forgotPassword,
                  shape: BeveledRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 4,
                  overlayColor: AppColors.forgotPassword.withOpacity(0.2),
                ),
                child: const Text("Buy Plants", style: TextStyle(fontSize: 15, color: AppColors.forgotPassword)),
              ),
            ),
            const SizedBox(height: 24),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600, color: Colors.white),
                children: [
                  TextSpan(text: 'Carbon '),
                  TextSpan(text: 'credit\ntrading', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Transform your environmental impact into revenue. Trade verified carbon credits and contribute to global sustainability while generating income.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 24),
            _HomeTradingCard(),
            const SizedBox(height: 32),
            _HomeFeaturesList(),
            const SizedBox(height: 32),
            _HomeGlobalImpactSection(),
            // ── IoT Section ──
            const SizedBox(height: 24),
            // Smart Features Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  // IoT Monitoring Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.wifi,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'IoT Monitoring',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Real-time monitoring and automated controls',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '24/7 Monitoring',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Data Analytics Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.bar_chart,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Data Analytics',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'AI-powered insights for maximum yield optimization',
                          style: TextStyle(
                            fontSize: 14,
                              color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '40% Yield Increase',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Hydroponic Systems Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Hydroponic Systems',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '95% less water usage with precision nutrient delivery',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '95% Water Savings',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // LED Growing Lights Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.bolt,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'LED Growing Lights',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Energy-efficient full-spectrum LED technology',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '60% Energy Efficient',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Climate Control Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.thermostat,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Climate Control',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Optimal temperature and humidity management',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '±1°C Precision',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Pest-Free Environment Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.forgotPassword,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.shield,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Pest-Free Environment',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Controlled environment eliminates pests naturally',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Text(
                          '100% Pesticide-Free',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                              color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Control your plant button
                  Center(
  child: AnimatedButton(
    onTap: () {
      Navigator.of(context).push(_buildAnimatedRoute(const WelcomeIoTScreen()));
    },
    icon: const Icon(Icons.sensors, color: Colors.white, size: 24), // Icon color changed to white
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(140, 48),
      backgroundColor: AppColors.forgotPassword, // Background color changed to 0xFF507d54
      foregroundColor: Colors.white, // Ensures text/icon interaction color
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      overlayColor: AppColors.forgotPassword.withOpacity(0.2), // Updated overlay color to match
    ),
    child: const Text(
      'Control your plant',
      style: TextStyle(fontSize: 15, color: Colors.white), // Text color changed to white
    ),
  ),
),
                ],
              ),
            ),
            const SizedBox(height: 80),
            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              child: const Text(
                'EPO - Growing the future vertically',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        );
        break;
      case 1:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          setState(() => _selectedBottomIndex = 0); // Reset to avoid re-navigation
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProductDetailScreen(),
            ),
          );
        });
        bodyContent = Container(); // Empty container to avoid showing anything
        break;
      case 2:
        bodyContent = Center(child: Text('Coin', style: Theme.of(context).textTheme.headlineMedium));
        break;
      case 3:
        bodyContent = Center(child: Text('Sensor', style: Theme.of(context).textTheme.headlineMedium));
        break;
      case 4:
        bodyContent = const ProfileScreen();
        break;
      default:
        bodyContent = Container();
    }

    if (_selectedBottomIndex == 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() => _selectedBottomIndex = 0); // Reset to avoid re-navigation
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ProductDetailScreen(),
          ),
        );
      });
    }

    if (_selectedBottomIndex == 2) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() => _selectedBottomIndex = 0); // Reset to avoid re-navigation
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const CarbonTradesDashboard(),
          ),
        );
      });
    }

    if (_selectedBottomIndex == 3) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() => _selectedBottomIndex = 0); // Reset to avoid re-navigation
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const WelcomeIoTScreen(),
          ),
        );
      });
    }

    if (_selectedBottomIndex == 4) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() => _selectedBottomIndex = 0); // Reset to avoid re-navigation
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ProfileScreen(),
          ),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        // Removed title to hide "Home" text
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0), // Added padding to adjust alignment
            child: Builder(
              builder: (context) => GestureDetector(
                onTap: () => Scaffold.of(context).openEndDrawer(),
                child: const CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage('assets/profile.jpeg'), // Profile image
                ),
              ),
            ),
          ),
        ],
      ),
      
      body: bodyContent,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedBottomIndex,
        onTap: (index) {
          setState(() {
            _selectedBottomIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: ScaleOnTap(
              onPressed: () {
                setState(() => _selectedBottomIndex = 0);
              },
              child: const Icon(Icons.home, color: AppColors.whiteText),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: ScaleOnTap(
              onPressed: () {
                setState(() => _selectedBottomIndex = 1);
              },
              child: const Icon(Icons.local_florist, color: AppColors.whiteText),
            ),
            label: 'Plants',
          ),
          BottomNavigationBarItem(
            icon: ScaleOnTap(
              onPressed: () {
                setState(() => _selectedBottomIndex = 2);
              },
              child: const Icon(Icons.currency_bitcoin, color: AppColors.whiteText),
            ),
            label: 'Coin',
          ),
          BottomNavigationBarItem(
            icon: ScaleOnTap(
              onPressed: () {
                setState(() => _selectedBottomIndex = 3);
              },
              child: const Icon(Icons.sensors, color: AppColors.whiteText),
            ),
            label: 'Sensor',
          ),
          BottomNavigationBarItem(
            icon: ScaleOnTap(
              onPressed: () {
                setState(() => _selectedBottomIndex = 4);
              },
              child: const Icon(Icons.person, color: AppColors.whiteText),
            ),
            label: 'Profile',
          ),
        ],
        backgroundColor: AppColors.primary,
        selectedItemColor: AppColors.forgotPassword,
        unselectedItemColor: AppColors.whiteText,
        selectedLabelStyle: const TextStyle(color: AppColors.accentGreen, fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(color: AppColors.whiteText),
      ),
    );
  }
}

// Helper for animated page transitions
Route _buildAnimatedRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.ease;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}

class AnimatedPlantCard extends StatefulWidget {
  final Map<String, String> plant;
  const AnimatedPlantCard({super.key, required this.plant});

  @override
  State<AnimatedPlantCard> createState() => _AnimatedPlantCardState();
}

class _AnimatedPlantCardState extends State<AnimatedPlantCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offset;
  late Animation<double> _opacity;

  IconData _plantIcon(String name) {
    switch (name.toLowerCase()) {
      case 'basil':
        return Icons.eco;
      case 'lettuce':
        return Icons.grass;
      case 'tomato':
        return Icons.local_pizza;
      default:
        return Icons.local_florist;
    }
  }

  Color _plantIconColor(String name) {
    switch (name.toLowerCase()) {
      case 'basil':
        return AppColors.accentGreen;
      case 'lettuce':
        return AppColors.secondaryGreen;
      case 'tomato':
        return AppColors.buttonActive;
      default:
        return AppColors.secondaryGreen;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
    _offset = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offset,
      child: FadeTransition(
        opacity: _opacity,
        child: Card(
          color: AppColors.cardBackground,
          child: ListTile(
            leading: Icon(
              _plantIcon(widget.plant['name'] ?? ''),
              color: _plantIconColor(widget.plant['name'] ?? ''),
              size: 32,
            ),
            title: Text(
              widget.plant['name']!,
              style: const TextStyle(color: AppColors.whiteText, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              widget.plant['desc']!,
              style: const TextStyle(color: AppColors.whiteText),
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final ButtonStyle? style;
  final Widget? icon;
  const AnimatedButton({required this.child, required this.onTap, this.style, this.icon, super.key});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 1.0;

  void _handleTap() async {
    setState(() => _scale = 0.93);
    await Future.delayed(const Duration(milliseconds: 90));
    setState(() => _scale = 1.0);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 90),
      child: ElevatedButton.icon(
        icon: widget.icon ?? const Icon(Icons.check),
        label: widget.child,
        style: widget.style,
        onPressed: _handleTap,
      ),
    );
  }
}

class _HomeTradingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    ' 45.5',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                        color: AppColors.forgotPassword,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'per carbon credit',
                    style: TextStyle(color: Colors.white54, fontSize: 16),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.trending_up, color: AppColors.forgotPassword, size: 22),
                      SizedBox(width: 4),
                      Text(
                        '+12.5%',
                        style: TextStyle(
                          color: AppColors.forgotPassword,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 120,
            width: double.infinity,
            child: _HomeBarChart(),
          ),
        ],
      ),
    );
  }
}

class _HomeBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceBetween,
        maxY: 12,
        minY: 0,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: false),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 4, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 8, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 6, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 3, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 5, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 2, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 4, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 7, barRods: [BarChartRodData(toY: 7, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 8, barRods: [BarChartRodData(toY: 10, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 9, barRods: [BarChartRodData(toY: 8, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 10, barRods: [BarChartRodData(toY: 9, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
          BarChartGroupData(x: 11, barRods: [BarChartRodData(toY: 7, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
            BarChartGroupData(x: 12, barRods: [BarChartRodData(toY: 6, color: AppColors.forgotPassword, width: 8, borderRadius: BorderRadius.circular(4))]),
        ],
      ),
    );
  }
}

class _HomeFeaturesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _HomeFeatureItem(
          icon: Icons.verified,
          title: 'Verified Carbon Credits',
          description: 'All credits are third-party verified and meet international standards',
        ),
        SizedBox(height: 18),
        _HomeFeatureItem(
          icon: Icons.show_chart,
          title: 'Real-Time Trading',
          description: 'Access live carbon credit markets with transparent pricing',
        ),
        SizedBox(height: 18),
        _HomeFeatureItem(
          icon: Icons.trending_up,
          title: 'Impact Tracking',
          description: 'Monitor your environmental impact with detailed analytics',
        ),
        SizedBox(height: 18),
        _HomeFeatureItem(
          icon: Icons.attach_money,
          title: 'Revenue Generation',
          description: 'Monetize your sustainability efforts through carbon credit sales',
        ),
      ],
    );
  }
}

class _HomeFeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _HomeFeatureItem({required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.greenAccent, size: 32),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text(description, style: const TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }
}

class _HomeGlobalImpactSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            'Global Impact\nThrough Trading',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.forgotPassword),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _HomeImpactStat(icon: Icons.eco, value: '2.4M', label: 'CO₂ Reduced\ntons'),
              _HomeImpactStat(icon: Icons.trending_up, value: '850K', label: 'Credits Traded\ncredits'),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _HomeImpactStat(icon: Icons.attach_money, value: '\u002438.7M', label: 'Revenue Generated\ntotal'),
              _HomeImpactStat(icon: Icons.public, value: '12.5K', label: 'Active Traders\nusers'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, // Match page background
                foregroundColor: Colors.white, // White text
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                Navigator.of(context).pushNamed('/carbonTrades');
              },
              child: const Text(
                'Start Carbon Trading',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Join thousands of organizations monetizing their environmental impact',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _HomeImpactStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _HomeImpactStat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 32), // Icon color matches page background
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)), // Black text
        const SizedBox(height: 4),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black, fontSize: 12)), // Black text
      ],
    );
  }
}