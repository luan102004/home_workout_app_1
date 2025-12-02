class Meal {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String mealType; // breakfast, lunch, dinner, snack
  final int calories;
  final double protein; // grams
  final double carbs; // grams
  final double fat; // grams
  final List<String> ingredients;
  final List<String> instructions;
  final int prepTime; // minutes
  final String difficulty;

  Meal({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.mealType,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.ingredients,
    required this.instructions,
    required this.prepTime,
    required this.difficulty,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'mealType': mealType,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'ingredients': ingredients,
      'instructions': instructions,
      'prepTime': prepTime,
      'difficulty': difficulty,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      mealType: map['mealType'] ?? 'lunch',
      calories: map['calories'] ?? 0,
      protein: (map['protein'] ?? 0).toDouble(),
      carbs: (map['carbs'] ?? 0).toDouble(),
      fat: (map['fat'] ?? 0).toDouble(),
      ingredients: List<String>.from(map['ingredients'] ?? []),
      instructions: List<String>.from(map['instructions'] ?? []),
      prepTime: map['prepTime'] ?? 0,
      difficulty: map['difficulty'] ?? 'Easy',
    );
  }
}

class MealPlan {
  final String id;
  final String userId;
  final DateTime date;
  final List<Meal> meals;
  final int totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;

  MealPlan({
    required this.id,
    required this.userId,
    required this.date,
    required this.meals,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'meals': meals.map((m) => m.toMap()).toList(),
      'totalCalories': totalCalories,
      'totalProtein': totalProtein,
      'totalCarbs': totalCarbs,
      'totalFat': totalFat,
    };
  }

  factory MealPlan.fromMap(Map<String, dynamic> map) {
    return MealPlan(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      date: DateTime.parse(map['date']),
      meals: (map['meals'] as List<dynamic>?)
              ?.map((m) => Meal.fromMap(m as Map<String, dynamic>))
              .toList() ??
          [],
      totalCalories: map['totalCalories'] ?? 0,
      totalProtein: (map['totalProtein'] ?? 0).toDouble(),
      totalCarbs: (map['totalCarbs'] ?? 0).toDouble(),
      totalFat: (map['totalFat'] ?? 0).toDouble(),
    );
  }
}
