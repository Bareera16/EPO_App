import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

// Import AppColors from main.dart
class AppColors {
  static const Color primary = Color(0xFF181F2A);
  static const Color accentGreen = Color(0xFF1FE374);
  static const Color secondaryGreen = Color(0xFF2DE38A);
  static const Color cardBackground = Colors.white;
  static const Color whiteText = Color(0xFFFFFFFF);
  static const Color mutedText = Color(0xFFB0B8C1);
  static const Color buttonActive = Color(0xFF14C97B);
  static const Color yellowStar = Color(0xFFFFD600);
  static const Color primaryGreen = Color(0xFF507d54);
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedBottomIndex = 4; // Profile tab is selected

  @override
  void initState() {
    super.initState();
    // Fetch user profile when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.fetchUserProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.whiteText,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with profile info
              _buildProfileHeader(),
              
              // Menu items
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    _buildMenuItem(
                      icon: Icons.edit_outlined,
                      title: 'Edit Profile',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.bookmark_outline,
                      title: 'Collections of Status',
                      onTap: () {
                        // Navigate to collections
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.block_outlined,
                      title: 'View Blocked Users',
                      onTap: () {
                        // Navigate to blocked users
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      onTap: () {
                        // Navigate to settings
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.logout_outlined,
                      title: 'Logout',
                      onTap: () {
                        _showLogoutDialog(context);
                      },
                      isLogout: true,
                    ),
                    SizedBox(height: 20), // Add bottom padding
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Bottom navigation bar - same as main.dart
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedBottomIndex,
        onTap: (index) {
          setState(() {
            _selectedBottomIndex = index;
          });
          // Handle navigation
          if (index == 0) {
            Navigator.of(context).pushReplacementNamed('/home');
          } else if (index == 1) {
            Navigator.of(context).pushReplacementNamed('/home');
            // Navigate to plants page
          } else if (index == 2) {
            Navigator.of(context).pushReplacementNamed('/home');
            // Navigate to carbon trades
          } else if (index == 3) {
            Navigator.of(context).pushReplacementNamed('/home');
            // Navigate to IoT
          }
          // Profile tab (index 4) stays on current screen
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: AppColors.primaryGreen),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_florist, color: AppColors.primaryGreen),
            label: 'Plants',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_bitcoin, color: AppColors.primaryGreen),
            label: 'Coin',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sensors, color: AppColors.primaryGreen),
            label: 'Sensor',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: AppColors.primaryGreen),
            label: 'Profile',
          ),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: AppColors.primaryGreen,
        selectedLabelStyle: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
        unselectedLabelStyle: TextStyle(color: AppColors.primaryGreen),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final userName = authProvider.userName ?? 'User';
        final userEmail = authProvider.userEmail ?? 'user@example.com';
        final userRole = authProvider.userRole ?? 'user';
        
        return Container(
          padding: EdgeInsets.all(20),
          color: AppColors.primaryGreen,
          child: Column(
            children: [
              // Profile Avatar with edit button
              Stack(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.cardBackground,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.cardBackground, width: 2),
                      ),
                      child: Icon(
                        Icons.edit,
                        color: AppColors.cardBackground,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 16),
              
              // Name
              Text(
                userName,
                style: TextStyle(
                  color: AppColors.whiteText,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              SizedBox(height: 6),
              
              // Role Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  userRole.toUpperCase(),
                  style: TextStyle(
                    color: AppColors.whiteText,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              
              SizedBox(height: 6),
              
              // Email
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  userEmail,
                  style: TextStyle(
                    color: AppColors.primaryGreen,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isLogout ? Colors.red.withOpacity(0.2) : AppColors.primaryGreen.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isLogout ? Colors.red : AppColors.primaryGreen,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isLogout ? Colors.red : AppColors.primaryGreen,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: AppColors.primaryGreen,
          size: 16,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: AppColors.cardBackground,
        hoverColor: AppColors.cardBackground,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(
            'Logout',
            style: TextStyle(
              color: AppColors.primaryGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: TextStyle(
              color: AppColors.primaryGreen,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.primaryGreen),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Handle logout logic using AuthProvider
                final authProvider = Provider.of<AuthProvider>(context, listen: false);
                authProvider.signOut();
                Navigator.of(context).pushReplacementNamed('/signin');
              },
              child: Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Additional Profile Edit Screen
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final _phoneController = TextEditingController(text: '+1 234 567 8900');
  final _passwordController = TextEditingController();
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with user data from AuthProvider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      _nameController.text = authProvider.userName ?? '';
      _emailController.text = authProvider.userEmail ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.whiteText),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: TextStyle(
            color: AppColors.whiteText,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              // Save changes using AuthProvider
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              
              // Update profile info
              authProvider.updateUserProfile(
                name: _nameController.text,
                email: _emailController.text,
              );
              
              // Update password if provided
              if (_passwordController.text.isNotEmpty) {
                await authProvider.updatePassword(_passwordController.text);
              }
              
              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Profile updated successfully!',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: AppColors.primaryGreen,
                ),
              );
              
              Navigator.pop(context);
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.white),
              foregroundColor: MaterialStateProperty.all(AppColors.primaryGreen),
              padding: MaterialStateProperty.all(EdgeInsets.symmetric(vertical: 15)),
              shape: MaterialStateProperty.all(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              )),
            ),
            child: Text(
              'Save',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image Editor
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage('https://via.placeholder.com/120'),
                    backgroundColor: AppColors.cardBackground,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.cardBackground, width: 3),
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        color: AppColors.cardBackground,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
           // Form Fields
_buildTextField(
  controller: _nameController,
  label: 'Full Name',
  icon: Icons.person_outline,
),
SizedBox(height: 24),
_buildTextField(
  controller: _emailController,
  label: 'Email',
  icon: Icons.email_outlined,
),
SizedBox(height: 24),
// Password field
Container(
  decoration: BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(12),
  ),
  child: TextField(
    controller: _passwordController,
    obscureText: !_showPassword,
    style: TextStyle(color: Colors.black),
    decoration: InputDecoration(
      labelText: 'Password',
      labelStyle: TextStyle(
        color: Colors.black, // <- Black floating label
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always, // <- Always float
      prefixIcon: Icon(Icons.lock_outline, color: AppColors.primaryGreen),
      suffixIcon: IconButton(
        icon: Icon(
          _showPassword ? Icons.visibility : Icons.visibility_off,
          color: AppColors.primaryGreen,
        ),
        onPressed: () {
          setState(() {
            _showPassword = !_showPassword;
          });
        },
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: Colors.transparent,
      contentPadding: EdgeInsets.fromLTRB(16, 26, 16, 10), // top padding increased
    ),
  ),
),
SizedBox(height: 40),

            // Action Buttons
            Row(
  children: [
    Expanded(
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red, // Cancel button red
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text('Cancel'),
      ),
    ),
    SizedBox(width: 15),
    Expanded(
      child: ElevatedButton(
        onPressed: () async {
          final authProvider = Provider.of<AuthProvider>(context, listen: false);
          authProvider.updateUserProfile(
            name: _nameController.text,
            email: _emailController.text,
          );
          if (_passwordController.text.isNotEmpty) {
            await authProvider.updatePassword(_passwordController.text);
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Profile updated successfully!', style: TextStyle(color: Colors.white)),
              backgroundColor: AppColors.primaryGreen,
            ),
          );
          Navigator.pop(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white, // Save button white
          foregroundColor: AppColors.primaryGreen,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text('Save Changes'),
      ),
    ),
  ],
)

          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
}) {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(12),
    ),
    child: TextField(
      controller: controller,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.black,
          fontSize: 16,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIcon: Icon(icon, color: AppColors.primaryGreen),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(vertical: 24, horizontal: 20), // Spacing increased here
      ),
    ),
  );
}


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}