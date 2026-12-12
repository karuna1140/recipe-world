import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  final String category;
  const MealListScreen({super.key, required this.category});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final api = MealApi();
  late Future<List<Meal>> mealsFuture;

  @override
  void initState() {
    super.initState();
    mealsFuture = api.fetchMealsByCategory(widget.category);
  }

  void retry() => setState(() => mealsFuture = api.fetchMealsByCategory(widget.category));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: FutureBuilder<List<Meal>>(
        future: mealsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return _RetryMessage(onRetry: retry);
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) return const Center(child: Text('No meals found in this category.'));
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: meals.length,
            itemBuilder: (_, index) => MealCard(meal: meals[index]),
          );
        },
      ),
    );
  }
}

class _RetryMessage extends StatelessWidget {
  final VoidCallback onRetry;
  const _RetryMessage({required this.onRetry});
  @override
  Widget build(BuildContext context) => Center(child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text('Unable to load meals. Please check your internet connection.'),
      const SizedBox(height: 10),
      FilledButton(onPressed: onRetry, child: const Text('Retry')),
    ],
  ));
}
