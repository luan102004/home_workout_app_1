class User {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final int age;
  final double weight;
  final double height;
  final String gender;
  final String fitnessLevel;
  final List<String> goals;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.fitnessLevel,
    required this.goals,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'age': age,
      'weight': weight,
      'height': height,
      'gender': gender,
      'fitnessLevel': fitnessLevel,
      'goals': goals,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      photoUrl: map['photoUrl'],
      age: map['age'] ?? 0,
      weight: (map['weight'] ?? 0).toDouble(),
      height: (map['height'] ?? 0).toDouble(),
      gender: map['gender'] ?? '',
      fitnessLevel: map['fitnessLevel'] ?? 'Beginner',
      goals: List<String>.from(map['goals'] ?? []),
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? photoUrl,
    int? age,
    double? weight,
    double? height,
    String? gender,
    String? fitnessLevel,
    List<String>? goals,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      gender: gender ?? this.gender,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      goals: goals ?? this.goals,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  double get bmi => weight / ((height / 100) * (height / 100));
}
