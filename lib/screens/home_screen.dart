import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../services/recipe_service.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';
import 'recipe_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RecipeService _recipeService = RecipeService();

  final TextEditingController _searchController = TextEditingController();

  late Future<List<Recipe>> _recipesFuture;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _recipesFuture = _recipeService.loadRecipes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetails(Recipe recipe, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailsScreen(recipe: recipe, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<Recipe>>(
          future: _recipesFuture,
          builder: (context, snapshot) {
            // Loading state
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: AppTheme.primary),
              );
            }

            // Error state
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 55,
                        color: AppTheme.secondary,
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Something went wrong!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${snapshot.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppTheme.textSecondary),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _recipesFuture = _recipeService.loadRecipes();
                          });
                        },
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final List<Recipe> recipes = snapshot.data ?? [];

            final int totalIngredients = recipes.fold(
              0,
              (sum, recipe) => sum + recipe.ingredients.length,
            );

            final List<int> filteredIndexes = [];

            for (int i = 0; i < recipes.length; i++) {
              if (recipes[i].title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              )) {
                filteredIndexes.add(i);
              }
            }

            final bool hasSearch = _searchQuery.isNotEmpty;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'CULINARY COLLECTION',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 10,
                              letterSpacing: 3,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'FOOD RECIPE.',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.restaurant_menu,
                          color: AppTheme.primary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  // Heading
                  const Text(
                    'Explore your',
                    style: TextStyle(
                      fontSize: 31,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                      letterSpacing: -1,
                    ),
                  ),

                  const Text(
                    'flavours.',
                    style: TextStyle(
                      fontSize: 37,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                      letterSpacing: -1.5,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Find inspiration for your next delicious meal.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Search field
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search recipes...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: AppTheme.primary,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                              icon: const Icon(
                                Icons.close,
                                color: AppTheme.textSecondary,
                              ),
                            )
                          : const Icon(
                              Icons.tune,
                              color: AppTheme.textSecondary,
                            ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Statistics
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.menu_book_rounded,
                          value: recipes.length.toString(),
                          label: 'TOTAL RECIPES',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.shopping_basket_outlined,
                          value: totalIngredients.toString(),
                          label: 'INGREDIENTS',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Featured recipe
                  if (!hasSearch && recipes.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'FEATURED RECIPE',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Text(
                          "EDITOR'S PICK",
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    _buildFeaturedRecipe(recipes.first),

                    const SizedBox(height: 30),
                  ],

                  // Recipe list heading
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'EXPLORE ALL RECIPES',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        '${filteredIndexes.length.toString().padLeft(2, '0')} RECIPES',
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 17),

                  // Dynamic recipe list
                  if (filteredIndexes.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 45),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 45,
                              color: AppTheme.textSecondary,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'No recipes found.',
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredIndexes.length,
                      itemBuilder: (context, index) {
                        final int recipeIndex = filteredIndexes[index];

                        final Recipe recipe = recipes[recipeIndex];

                        return RecipeCard(
                          recipe: recipe,
                          index: recipeIndex,
                          onTap: () {
                            _openDetails(recipe, recipeIndex);
                          },
                        );
                      },
                    ),

                  const SizedBox(height: 20),

                  // Footer
                  const Center(
                    child: Text(
                      'GOOD FOOD. GOOD MOOD.',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 9,
                        letterSpacing: 3,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primary, size: 22),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              letterSpacing: 1,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedRecipe(Recipe recipe) {
    return GestureDetector(
      onTap: () => _openDetails(recipe, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF354B32), Color(0xFF1B291F)],
          ),
          border: Border.all(color: AppTheme.primary.withValues(alpha: 0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '01 / SIGNATURE DISH',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 10,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.north_east, color: AppTheme.primary, size: 21),
              ],
            ),

            const SizedBox(height: 20),

            const Center(child: Text('🍝', style: TextStyle(fontSize: 76))),

            const SizedBox(height: 20),

            Text(
              recipe.title,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              recipe.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                const Icon(Icons.restaurant, color: AppTheme.primary, size: 15),
                const SizedBox(width: 7),
                Text(
                  '${recipe.ingredients.length} ingredients',
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 11,
                  ),
                ),
                const Spacer(),
                const Text(
                  'VIEW RECIPE',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
