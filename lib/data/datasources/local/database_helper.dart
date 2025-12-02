import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/workout.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('workout_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    // Workouts Table
    await db.execute('''
      CREATE TABLE workouts (
        id $idType,
        name $textType,
        description $textType,
        imageUrl $textType,
        duration $intType,
        difficulty $textType,
        category $textType,
        calories $intType,
        createdAt $textType
      )
    ''');

    // Exercises Table
    await db.execute('''
      CREATE TABLE exercises (
        id $idType,
        workoutId $textType,
        name $textType,
        description $textType,
        sets $intType,
        reps $intType,
        restTime $intType,
        videoUrl $textType,
        imageUrl $textType,
        FOREIGN KEY (workoutId) REFERENCES workouts (id)
      )
    ''');

    // Workout History
    await db.execute('''
      CREATE TABLE workout_history (
        id $idType,
        workoutId $textType,
        userId $textType,
        completedAt $textType,
        duration $intType,
        caloriesBurned $intType,
        FOREIGN KEY (workoutId) REFERENCES workouts (id)
      )
    ''');
  }

  // CRUD Operations for Workouts
  Future<int> createWorkout(Workout workout) async {
    final db = await instance.database;
    return await db.insert('workouts', workout.toMap());
  }

  Future<Workout?> readWorkout(String id) async {
    final db = await instance.database;
    final maps = await db.query(
      'workouts',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      final workout = Workout.fromMap(maps.first);
      final exercises = await readExercisesByWorkoutId(id);
      return workout.copyWith(exercises: exercises);
    }
    return null;
  }

  Future<List<Workout>> readAllWorkouts() async {
    final db = await instance.database;
    final result = await db.query('workouts', orderBy: 'createdAt DESC');

    List<Workout> workouts = [];
    for (var map in result) {
      final workout = Workout.fromMap(map);
      final exercises = await readExercisesByWorkoutId(workout.id);
      workouts.add(workout.copyWith(exercises: exercises));
    }
    return workouts;
  }

  Future<int> updateWorkout(Workout workout) async {
    final db = await instance.database;
    return db.update(
      'workouts',
      workout.toMap(),
      where: 'id = ?',
      whereArgs: [workout.id],
    );
  }

  Future<int> deleteWorkout(String id) async {
    final db = await instance.database;
    await deleteExercisesByWorkoutId(id);
    return await db.delete(
      'workouts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Exercise Operations
  Future<int> createExercise(Exercise exercise, String workoutId) async {
    final db = await instance.database;
    final map = exercise.toMap();
    map['workoutId'] = workoutId;
    return await db.insert('exercises', map);
  }

  Future<List<Exercise>> readExercisesByWorkoutId(String workoutId) async {
    final db = await instance.database;
    final maps = await db.query(
      'exercises',
      where: 'workoutId = ?',
      whereArgs: [workoutId],
    );
    return maps.map((map) => Exercise.fromMap(map)).toList();
  }

  Future<int> deleteExercisesByWorkoutId(String workoutId) async {
    final db = await instance.database;
    return await db.delete(
      'exercises',
      where: 'workoutId = ?',
      whereArgs: [workoutId],
    );
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
