import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../theme/app_theme.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final Recipe recipe;
  final int index;

  const RecipeDetailsScreen({
    super.key,
    required this.recipe,
    required this.index,
  });

  static const List<String> foodEmojis = [
    '🍝',
    '🥗',
    '🥤',
    '🍗',
    '🐟',
    '🍛',
    '🫐',
  ];

  static const List<List<Color>> gradients = [
    [Color(0xFF405B37), Color(0xFF243B2B)],
    [Color(0xFF68452F), Color(0xFF34251E)],
    [Color(0xFF57416A), Color(0xFF30243B)],
    [Color(0xFF315B61), Color(0xFF1D3438)],
    [Color(0xFF6B4835), Color(0xFF38271F)],
    [Color(0xFF52613A), Color(0xFF293421)],
    [Color(0xFF63435A), Color(0xFF36263A)],
  ];

  @override
  Widget build(BuildContext context) {
    final emoji = foodEmojis[index % foodEmojis.length];
    final colors = gradients[index % gradients.length];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top navigation
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppTheme.textPrimary,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.surface,
                      ),
                    ),

                    const Text(
                      'RECIPE DETAILS',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 11,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 48),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Food illustration
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: colors,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 18,
                        right: 18,
                        child: Text(
                          '0${index + 1}',
                          style: TextStyle(
                            fontSize: 55,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withValues(alpha: 0.10),
                          ),
                        ),
                      ),

                      Center(
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 105),
                        ),
                      ),

                      Positioned(
                        left: 20,
                        bottom: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'NEO COLLECTION',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Recipe information
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 23),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DISCOVER THE FLAVOUR',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontSize: 10,
                        letterSpacing: 3,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      recipe.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 31,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -1,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      recipe.description,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(height: 27),

                    // Ingredient information
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.shopping_basket_outlined,
                              color: AppTheme.primary,
                              size: 25,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                recipe.ingredients.length.toString(),
                                style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'INGREDIENTS REQUIRED',
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 9,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Ingredient list heading
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Ingredients',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${recipe.ingredients.length} ITEMS',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontSize: 10,
                            letterSpacing: 1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Dynamic ingredient list
                    ...recipe.ingredients.map((ingredient) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 11),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 17,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.04),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle_outline,
                              color: AppTheme.primary,
                              size: 19,
                            ),

                            const SizedBox(width: 13),

                            Expanded(
                              child: Text(
                                ingredient,
                                style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 14,
                                ),
                              ),
                            ),

                            const Icon(
                              Icons.restaurant,
                              color: AppTheme.textSecondary,
                              size: 16,
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 25),

                    const Center(
                      child: Text(
                        'COOK WITH PASSION.',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 10,
                          letterSpacing: 3,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
