import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MealPlanScreen extends StatefulWidget {
  const MealPlanScreen({super.key});

  @override
  State<MealPlanScreen> createState() => _MealPlanScreenState();
}

class _MealPlanScreenState extends State<MealPlanScreen> {
  DateTime _selectedDate = DateTime.now();

  // Sample meal data
  final Map<String, List<Map<String, dynamic>>> _mealsByType = {
    'breakfast': [
      {
        'name': 'Yến mạch với hoa quả',
        'calories': 350,
        'protein': 12,
        'carbs': 55,
        'fat': 8,
      },
    ],
    'lunch': [
      {
        'name': 'Cơm gà nướng',
        'calories': 520,
        'protein': 35,
        'carbs': 65,
        'fat': 12,
      },
    ],
    'dinner': [
      {
        'name': 'Salad cá hồi',
        'calories': 420,
        'protein': 30,
        'carbs': 25,
        'fat': 22,
      },
    ],
    'snack': [
      {
        'name': 'Hạnh nhân và táo',
        'calories': 180,
        'protein': 6,
        'carbs': 20,
        'fat': 10,
      },
    ],
  };

  int get _totalCalories {
    int total = 0;
    _mealsByType.forEach((key, meals) {
      for (var meal in meals) {
        total += meal['calories'] as int;
      }
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kế Hoạch Ăn Uống'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: _selectDate,
          ),
        ],
      ),
      body: Column(
        children: [
          // Date selector
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    setState(() {
                      _selectedDate =
                          _selectedDate.subtract(const Duration(days: 1));
                    });
                  },
                ),
                Column(
                  children: [
                    Text(
                      DateFormat('EEEE', 'vi').format(_selectedDate),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      DateFormat('dd/MM/yyyy').format(_selectedDate),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    setState(() {
                      _selectedDate =
                          _selectedDate.add(const Duration(days: 1));
                    });
                  },
                ),
              ],
            ),
          ),

          // Daily summary
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.blue.shade700],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text(
                  'Tổng Calories Hôm Nay',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_totalCalories / 2000',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: _totalCalories / 2000,
                  backgroundColor: Colors.white30,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNutrientInfo('Protein', '83g', Colors.white),
                    _buildNutrientInfo('Carbs', '165g', Colors.white),
                    _buildNutrientInfo('Fat', '52g', Colors.white),
                  ],
                ),
              ],
            ),
          ),

          // Meal list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildMealSection(
                    'Sáng', 'breakfast', Icons.wb_sunny, Colors.orange),
                _buildMealSection(
                    'Trưa', 'lunch', Icons.wb_sunny_outlined, Colors.amber),
                _buildMealSection(
                    'Tối', 'dinner', Icons.nightlight, Colors.indigo),
                _buildMealSection('Snack', 'snack', Icons.cookie, Colors.brown),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddMealDialog();
        },
        icon: const Icon(Icons.add),
        label: const Text('Thêm món'),
      ),
    );
  }

  Widget _buildNutrientInfo(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: color.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildMealSection(
      String title, String type, IconData icon, Color color) {
    final meals = _mealsByType[type] ?? [];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          meals.isEmpty
              ? 'Chưa có món ăn'
              : '${meals.length} món - ${meals.fold<int>(0, (sum, meal) => sum + (meal['calories'] as int))} cal',
        ),
        children: [
          if (meals.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Chưa có món ăn nào',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            )
          else
            ...meals.map((meal) => _buildMealItem(meal, type)),
        ],
      ),
    );
  }

  Widget _buildMealItem(Map<String, dynamic> meal, String type) {
    return ListTile(
      title: Text(meal['name']),
      subtitle: Row(
        children: [
          _buildNutrientChip('${meal['calories']} cal', Colors.red),
          const SizedBox(width: 8),
          _buildNutrientChip('P: ${meal['protein']}g', Colors.blue),
          const SizedBox(width: 8),
          _buildNutrientChip('C: ${meal['carbs']}g', Colors.green),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          setState(() {
            _mealsByType[type]?.remove(meal);
          });
        },
      ),
    );
  }

  Widget _buildNutrientChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _showAddMealDialog() {
    final nameController = TextEditingController();
    final caloriesController = TextEditingController();
    String selectedType = 'breakfast';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm Món Ăn'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Tên món'),
              ),
              TextField(
                controller: caloriesController,
                decoration: const InputDecoration(labelText: 'Calories'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedType,
                decoration: const InputDecoration(labelText: 'Bữa ăn'),
                items: const [
                  DropdownMenuItem(value: 'breakfast', child: Text('Sáng')),
                  DropdownMenuItem(value: 'lunch', child: Text('Trưa')),
                  DropdownMenuItem(value: 'dinner', child: Text('Tối')),
                  DropdownMenuItem(value: 'snack', child: Text('Snack')),
                ],
                onChanged: (value) {
                  selectedType = value!;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  _mealsByType[selectedType]?.add({
                    'name': nameController.text,
                    'calories': int.tryParse(caloriesController.text) ?? 0,
                    'protein': 20,
                    'carbs': 30,
                    'fat': 10,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }
}
