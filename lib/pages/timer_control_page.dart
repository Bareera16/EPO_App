import 'package:flutter/material.dart';

class TimerControlPage extends StatelessWidget {
  const TimerControlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Yard'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background_grass.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black26, BlendMode.darken),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '04:20:15',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Total hours',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildControlButton(Icons.water_drop, 'High', () {
                    // Add high irrigation logic
                  }),
                  _buildControlButton(Icons.water_drop_outlined, 'Low', () {
                    // Add low irrigation logic
                  }),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildNavButton(Icons.home, 'Home', () {
                    Navigator.popUntil(context, ModalRoute.withName('/'));
                  }),
                  _buildNavButton(Icons.location_on, 'Places', () {
                    // Add navigation logic
                  }),
                  _buildNavButton(Icons.devices, 'Devices', () {
                    // Add navigation logic
                  }),
                  _buildNavButton(Icons.settings, 'Settings', () {
                    // Add navigation logic
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          // ignore: deprecated_member_use
          backgroundColor: Colors.white.withOpacity(0.9),
          foregroundColor: Colors.green[700],
          shape: const CircleBorder(),
          padding: const EdgeInsets.all(20),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 5),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onTap,
        tooltip: label,
      ),
    );
  }
}