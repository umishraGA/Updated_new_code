import 'dart:async';

import 'package:flutter/material.dart';
import 'package:myapp/common/navigation/route_manager.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onComplete;
  const SplashScreen({super.key, required this.onComplete});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    // Start the animation
    _animationController.forward();

    // After animation completes plus a small delay, navigate to main content
    Timer(const Duration(milliseconds: 2800), () {
      // Call the callback to update state in parent
      widget.onComplete();

      // Navigate to main page
      Navigator.of(context).pushReplacementNamed(RouteManager.mainPage);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors that represent a shopping/marketplace theme
    const primaryColor = Color(0xFF673AB7); // Deep purple
    const secondaryColor = Color(0xFFE91E63); // Pink

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5F5F5), // Light grey at top
              Color(0xFFE8E8E8), // Slightly darker at bottom
            ],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            'assets/logod.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              // Fallback icon in case image fails to load
                              return const Icon(
                                Icons.shopping_bag,
                                size: 80,
                                color: primaryColor,
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // App name
                      const Text(
                        "Happening Bazaar",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'FacebookSans',
                          letterSpacing: 1,
                          color: primaryColor, // Deep purple for brand name
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Tagline
                      Text(
                        "Shop trendy finds, amazing deals",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[700],
                          fontFamily: 'FacebookSans',
                        ),
                      ),

                      const SizedBox(height: 60),

                      // Loading indicator with custom colors
                      const SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(secondaryColor),
                          backgroundColor: Color(0xFFE0E0E0),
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
    );
  }
}
