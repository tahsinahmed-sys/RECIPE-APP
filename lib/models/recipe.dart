class Recipe {
  final String title;
  final String description;
  final List<String> ingredients;

  // Constructor
  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
  });

  // Factory constructor to convert JSON into Recipe object
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'] as String,
      description: json['description'] as String,
      ingredients: List<String>.from(json['ingredients']),
    );
  }
}
