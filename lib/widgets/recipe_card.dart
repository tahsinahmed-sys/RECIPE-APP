import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../theme/app_theme.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final int index;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.index,
    required this.onTap,
  });

  static const List<List<Color>> gradients = [
    [Color(0xFF405B37), Color(0xFF243B2B)],
    [Color(0xFF68452F), Color(0xFF34251E)],
    [Color(0xFF57416A), Color(0xFF30243B)],
    [Color(0xFF315B61), Color(0xFF1D3438)],
    [Color(0xFF6B4835), Color(0xFF38271F)],
    [Color(0xFF52613A), Color(0xFF293421)],
    [Color(0xFF63435A), Color(0xFF36263A)],
  ];

  static const List<String> foodEmojis = [
    '🍝',
    '🥗',
    '🥤',
    '🍗',
    '🐟',
    '🍛',
    '🫐',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = gradients[index % gradients.length];
    final emoji = foodEmojis[index % foodEmojis.length];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Food illustration
              Container(
                width: 105,
                height: 112,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                ),
                child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 47)),
                ),
              ),

              const SizedBox(width: 15),

              // Recipe information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RECIPE ${index + 1}',
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      recipe.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 9),

                    Row(
                      children: [
                        const Icon(
                          Icons.restaurant,
                          size: 13,
                          color: AppTheme.primary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '${recipe.ingredients.length} ingredients',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 5),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppTheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
