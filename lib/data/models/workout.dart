class Workout {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final int duration; // in minutes
  final String difficulty;
  final List<Exercise> exercises;
  final String category;
  final int calories;
  final DateTime createdAt;

  Workout({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.duration,
    required this.difficulty,
    required this.exercises,
    required this.category,
    required this.calories,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'duration': duration,
      'difficulty': difficulty,
      'exercises': exercises.map((e) => e.toMap()).toList(),
      'category': category,
      'calories': calories,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Workout.fromMap(Map<String, dynamic> map) {
    return Workout(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      duration: map['duration'] ?? 0,
      difficulty: map['difficulty'] ?? 'Beginner',
      exercises:
          (map['exercises'] as List<dynamic>?)
              ?.map((e) => Exercise.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      category: map['category'] ?? '',
      calories: map['calories'] ?? 0,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  Workout copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    int? duration,
    String? difficulty,
    List<Exercise>? exercises,
    String? category,
    int? calories,
    DateTime? createdAt,
  }) {
    return Workout(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      duration: duration ?? this.duration,
      difficulty: difficulty ?? this.difficulty,
      exercises: exercises ?? this.exercises,
      category: category ?? this.category,
      calories: calories ?? this.calories,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Exercise {
  final String id;
  final String name;
  final String description;
  final int sets;
  final int reps;
  final int restTime; // in seconds
  final String videoUrl;
  final String imageUrl;

  Exercise({
    required this.id,
    required this.name,
    required this.description,
    required this.sets,
    required this.reps,
    required this.restTime,
    required this.videoUrl,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'sets': sets,
      'reps': reps,
      'restTime': restTime,
      'videoUrl': videoUrl,
      'imageUrl': imageUrl,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      sets: map['sets'] ?? 0,
      reps: map['reps'] ?? 0,
      restTime: map['restTime'] ?? 30,
      videoUrl: map['videoUrl'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
    );
  }
}
