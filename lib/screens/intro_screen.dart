import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'home_screen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openRecipes() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF26372A), Color(0xFF101410), Color(0xFF101410)],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand
                    Row(
                      children: [
                        const Icon(
                          Icons.restaurant_menu,
                          color: AppTheme.primary,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'FOOD RECIPE',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Food illustration
                    Center(
                      child: Container(
                        width: 260,
                        height: 260,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const RadialGradient(
                            colors: [
                              Color(0xFF526A42),
                              Color(0xFF263729),
                              Color(0xFF172018),
                            ],
                          ),
                          border: Border.all(
                            color: AppTheme.primary.withValues(alpha: 0.25),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withValues(alpha: 0.12),
                              blurRadius: 65,
                              spreadRadius: 8,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text('🍝', style: TextStyle(fontSize: 115)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 45),

                    // Intro text
                    const Text(
                      'THE ART OF',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Every dish\n'
                      'tells a story.',
                      style: TextStyle(
                        fontSize: 46,
                        height: 1.1,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -1.8,
                        color: AppTheme.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Crave-worthy recipes, vibrant '
                      'flavours and fresh inspiration for every meal '
                      'on your table.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.7,
                        color: AppTheme.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Explore button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _openRecipes,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'Explore Recipes',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    const Center(
                      child: Text(
                        'MADE FOR PEOPLE WHO LOVE COOKING',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 10,
                          letterSpacing: 3,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
