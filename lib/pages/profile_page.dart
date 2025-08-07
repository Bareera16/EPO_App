import 'package:flutter/material.dart';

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

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _nameController = TextEditingController(text: 'Jonas Kahnwald');
  final TextEditingController _emailController = TextEditingController(text: 'jonas_kahnwald@gmail.com');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.primaryGreen, // Changed to 0xFF507d54
      ),
      backgroundColor: AppColors.primaryGreen, // Changed to 0xFF507d54
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground, // Changed to white
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/logo.jpeg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text('Name', style: TextStyle(color: AppColors.primaryGreen, fontSize: 16)), // Changed to 0xFF507d54
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              style: TextStyle(color: AppColors.primaryGreen), // Changed to 0xFF507d54
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.cardBackground, // Changed to white
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                hintText: 'Enter your name',
                hintStyle: TextStyle(color: AppColors.primaryGreen.withOpacity(0.38)), // Changed to 0xFF507d54
              ),
            ),
            const SizedBox(height: 20),
            Text('Email', style: TextStyle(color: AppColors.primaryGreen, fontSize: 16)), // Changed to 0xFF507d54
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              style: TextStyle(color: AppColors.primaryGreen), // Changed to 0xFF507d54
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.cardBackground, // Changed to white
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                hintText: 'Enter your email',
                hintStyle: TextStyle(color: AppColors.primaryGreen.withOpacity(0.38)), // Changed to 0xFF507d54
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Save logic here (e.g., update provider or backend)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Profile updated!',
                        style: TextStyle(color: Colors.white), // Changed to white
                      ),
                      backgroundColor: AppColors.primaryGreen, // Changed to 0xFF507d54
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // Changed to white
                  foregroundColor: AppColors.primaryGreen, // Changed to 0xFF507d54
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Save', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}