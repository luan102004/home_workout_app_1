import 'package:share_plus/share_plus.dart';
import '../../data/models/workout.dart';

class SharingService {
  // Share workout
  static Future<void> shareWorkout(Workout workout) async {
    final text = '''
🏋️ Bài Tập: ${workout.name}

📝 ${workout.description}

⏱️ Thời lượng: ${workout.duration} phút
🔥 Calories: ${workout.calories} cal
📊 Độ khó: ${workout.difficulty}
📁 Danh mục: ${workout.category}

💪 ${workout.exercises.length} bài tập con

Tải app Home Workout để luyện tập ngay!
    ''';

    await Share.share(
      text,
      subject: 'Bài tập ${workout.name}',
    );
  }

  // Share workout progress
  static Future<void> shareProgress({
    required int totalWorkouts,
    required int totalDuration,
    required int totalCalories,
  }) async {
    final text = '''
🎯 Kết Quả Luyện Tập Của Tôi

💪 Tổng số buổi tập: $totalWorkouts
⏱️ Tổng thời gian: $totalDuration phút
🔥 Tổng calories đốt cháy: $totalCalories cal

Tham gia cùng tôi với app Home Workout! 🚀
    ''';

    await Share.share(text);
  }

  // Share achievement
  static Future<void> shareAchievement(String achievement) async {
    final text = '''
🏆 Thành Tích Mới!

$achievement

💪 Cùng luyện tập với Home Workout!
    ''';

    await Share.share(text);
  }

  // Share app
  static Future<void> shareApp() async {
    const text = '''
💪 Home Workout App

Ứng dụng luyện tập tại nhà tuyệt vời!

✅ Hàng trăm bài tập
✅ Theo dõi tiến độ
✅ Lịch tập tự động
✅ Hoàn toàn miễn phí

Tải ngay! 🚀
    ''';

    await Share.share(text);
  }
}
