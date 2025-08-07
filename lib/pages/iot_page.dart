import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// Import AppColors from main.dart
class AppColors {
  static const Color primary = Color(0xFF181F2A);
  static const Color accentGreen = Color(0xFF1FE374);
  static const Color secondaryGreen = Color(0xFF2DE38A);
  static const Color cardBackground = Colors.white; // Changed to white
  static const Color whiteText = Color(0xFFFFFFFF);
  static const Color mutedText = Color(0xFFB0B8C1);
  static const Color buttonActive = Color(0xFF14C97B);
  static const Color yellowStar = Color(0xFFFFD600);
  static const Color primaryGreen = Color(0xFF507d54); // Added variable for 0xFF507d54
}

// Welcome Screen Class
class WelcomeIoTScreen extends StatefulWidget {
  const WelcomeIoTScreen({super.key});
  
  @override
  _WelcomeIoTScreenState createState() => _WelcomeIoTScreenState();
}

class _WelcomeIoTScreenState extends State<WelcomeIoTScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.forward();

    // Auto navigate after 3 seconds
    Timer(Duration(seconds: 3), () {
      _navigateToIoTDashboard();
    });
  }

  void _navigateToIoTDashboard() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => IoTDashboard(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: Duration(milliseconds: 800),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: _navigateToIoTDashboard,
        child: Container(
          decoration: BoxDecoration(
          color: AppColors.primaryGreen, // Changed from LinearGradient to solid primaryGreen
        ),
          child: Center(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryGreen, // Replaced accentGreen
                                AppColors.secondaryGreen,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryGreen.withOpacity(0.3), // Replaced accentGreen
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.sensors,
                            size: 60,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          'Welcome to IoT Control',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.whiteText,
                            letterSpacing: 1.2,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Smart Agriculture Dashboard',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.mutedText,
                            letterSpacing: 0.8,
                          ),
                        ),
                        SizedBox(height: 50),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.mutedText.withOpacity(0.3)),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            'Tap to continue or wait...',
                            style: TextStyle(
                              color: AppColors.mutedText,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// IoT Dashboard Screen
class IoTDashboard extends StatefulWidget {
  const IoTDashboard({super.key});
  
  @override
  _IoTDashboardState createState() => _IoTDashboardState();
}

class _IoTDashboardState extends State<IoTDashboard> {
  // Sensor Data
  double temperature = 24.0;
  double humidity = 65.0;
  double phLevel = 6.8;
  double waterLevel = 75.0;
  double soilMoisture = 45.0;
  double lightIntensity = 80.0;
  
  // Control States
  bool waterPumpOn = false;
  bool fanOn = false;
  bool lightsOn = true;
  bool heaterOn = false;
  String currentMode = 'AUTO';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen, // Changed from AppColors.primary to 0xFF507d54
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildEnergyCard(),
                    SizedBox(height: 20),
                    _buildSensorGrid(),
                    SizedBox(height: 20),
                    _buildControlGrid(),
                  ],
                ),
              ),
            ),
            _buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop(); // Go back to previous screen
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withOpacity(0.2), // Replaced accentGreen
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.cardBackground, // Replaced accentGreen
                size: 20,
              ),
            ),
          ),
          SizedBox(width: 15),
          // Status indicators
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.primaryGreen, // Replaced accentGreen
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 5),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.primaryGreen, // Replaced accentGreen
              shape: BoxShape.circle,
            ),
          ),
          Spacer(),
          // Title
          Text(
            'IoT Dashboard',
            style: TextStyle(
              color: AppColors.whiteText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          // Profile avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primaryGreen, // Replaced accentGreen
            child: Icon(Icons.person, color: AppColors.primary, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildEnergyCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.cardBackground, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Hello Agriculture! 👋',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              Text(
                'Add Device',
                style: TextStyle(
                  color: AppColors.whiteText,
                  fontSize: 14,
                ),
              ),
              SizedBox(width: 5),
              Icon(Icons.help_outline, color: AppColors.mutedText, size: 16),
            ],
          ),
          SizedBox(height: 5),
          Text(
            'Smart Farm Management',
            style: TextStyle(
              color: Colors.black.withOpacity(0.5),
              fontSize: 14,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground, // Replaced accentGreen
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.water_drop, color: AppColors.primaryGreen, size: 20),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${waterLevel.toInt()}%',
                      style: TextStyle(
                        color: AppColors.whiteText,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Water usage this month',
                      style: TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.arrow_forward_ios, color: AppColors.mutedText, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensorGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Sensor Readings',
              style: TextStyle(
                color: AppColors.whiteText,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Text(
              'See all',
              style: TextStyle(
                color: AppColors.cardBackground, // Replaced accentGreen
                fontSize: 14,
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppColors.primaryGreen, // Replaced accentGreen
                size: 14),
          ],
        ),
        SizedBox(height: 15),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 1.2,
          children: [
            _buildSensorCard(
              'Temperature',
              '${temperature.toStringAsFixed(1)}°C',
              Icons.thermostat,
              AppColors.primaryGreen, // Replaced accentGreen
              temperature,
              40.0,
            ),
            _buildSensorCard(
              'Humidity',
              '${humidity.toStringAsFixed(0)}%',
              Icons.water_drop,
              AppColors.secondaryGreen,
              humidity,
              100.0,
            ),
            _buildSensorCard(
              'pH Level',
              phLevel.toStringAsFixed(1),
              Icons.science,
              AppColors.buttonActive,
              phLevel,
              14.0,
            ),
            _buildSensorCard(
              'Soil Moisture',
              '${soilMoisture.toStringAsFixed(0)}%',
              Icons.grass,
              AppColors.yellowStar,
              soilMoisture,
              100.0,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSensorCard(String title, String value, IconData icon, Color color, double currentValue, double maxValue) {
  return Container(
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            Spacer(),
            Text(
              title,
              style: TextStyle(
                color: Colors.black, // Changed from AppColors.mutedText
                fontSize: 12,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          value,
          style: TextStyle(
            color: Colors.black, // Changed from AppColors.whiteText
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        LinearProgressIndicator(
          value: currentValue / maxValue,
          backgroundColor: AppColors.mutedText.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    ),
  );
}



  Widget _buildControlGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Control Panel',
          style: TextStyle(
            color: AppColors.whiteText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 15),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 1.1,
          children: [
            _buildControlCard(
              'Water Pump',
              Icons.water,
              waterPumpOn,
              AppColors.primaryGreen, // Replaced accentGreen
              () => setState(() => waterPumpOn = !waterPumpOn),
            ),
            _buildControlCard(
              'Fan System',
              Icons.air,
              fanOn,
              AppColors.secondaryGreen,
              () => setState(() => fanOn = !fanOn),
            ),
            _buildControlCard(
              'LED Lights',
              Icons.lightbulb,
              lightsOn,
              AppColors.yellowStar,
              () => setState(() => lightsOn = !lightsOn),
            ),
            _buildControlCard(
              'Heater',
              Icons.local_fire_department,
              heaterOn,
              Colors.red,
              () => setState(() => heaterOn = !heaterOn),
            ),
          ],
        ),
        SizedBox(height: 20),
        _buildModeSelector(),
      ],
    );
  }

  Widget _buildControlCard(String title, IconData icon, bool isOn, Color color, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: title == 'Water Pump' && isOn ? Color(0xFF609e6c).withOpacity(0.2) : isOn ? color.withOpacity(0.2) : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: isOn ? Border.all(color: title == 'Water Pump' ? Color(0xFF609e6c) : color, width: 1) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: title == 'Water Pump' && isOn ? Color(0xFF609e6c) : isOn ? color : AppColors.mutedText.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: isOn ? AppColors.primary : AppColors.mutedText,
                  size: 20,
                ),
              ),
              Spacer(),
              Switch(
                value: isOn,
                onChanged: (value) => onTap(),
                activeColor: title == 'Water Pump' ? Color(0xFF609e6c) : color,
                activeTrackColor: (title == 'Water Pump' ? Color(0xFF609e6c) : color).withOpacity(0.3),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            isOn ? 'ON' : 'OFF',
            style: TextStyle(
              color: isOn ? (title == 'Water Pump' ? Color(0xFF609e6c) : color) : Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
  Widget _buildModeSelector() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operation Mode',
            style: TextStyle(
              color: AppColors.primaryGreen,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              _buildModeButton('AUTO', currentMode == 'AUTO'),
              SizedBox(width: 10),
              _buildModeButton('MANUAL', currentMode == 'MANUAL'),
              SizedBox(width: 10),
              _buildModeButton('ECO', currentMode == 'ECO'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModeButton(String mode, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => currentMode = mode),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryGreen : Colors.transparent, // Replaced accentGreen
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? AppColors.primaryGreen : AppColors.mutedText.withOpacity(0.3), // Replaced accentGreen
            ),
          ),
          child: Text(
            mode,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? AppColors.primary : AppColors.mutedText,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white, // Changed from AppColors.cardBackground
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, true),
          _buildNavItem(Icons.bar_chart, false),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen, // Replaced accentGreen
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.mic, color: AppColors.primary, size: 24),
          ),
          _buildNavItem(Icons.timeline, false),
          _buildNavItem(Icons.settings, false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isSelected) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Icon(
        icon,
        color: isSelected ? AppColors.primaryGreen : AppColors.mutedText, // Changed from accentGreen
        size: 24,
      ),
    );
  }
}