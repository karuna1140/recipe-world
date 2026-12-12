import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final Meal? initialMeal;
  const MealDetailScreen({super.key, required this.mealId, this.initialMeal});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final api = MealApi();
  late Future<Meal?> mealFuture;

  @override
  void initState() {
    super.initState();
    mealFuture = api.fetchMealDetails(widget.mealId);
  }

  Future<void> toggle(Meal meal) async {
    await FavoritesStorage.toggleFavorite(meal);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Details')),
      body: FutureBuilder<Meal?>(
        future: mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) {
            return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('Could not load recipe details.'),
              const SizedBox(height: 8),
              FilledButton(onPressed: () => setState(() => mealFuture = api.fetchMealDetails(widget.mealId)), child: const Text('Retry')),
            ]));
          }
          final meal = snapshot.data ?? widget.initialMeal;
          if (meal == null || meal.instructions.isEmpty) return const Center(child: Text('Recipe details are unavailable.'));
          final favorite = FavoritesStorage.isFavorite(meal.id);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(meal.imageUrl, height: 230, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(height: 180, child: Icon(Icons.restaurant, size: 60))),
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Text(meal.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
                  IconButton(
                    tooltip: favorite ? 'Remove from favorites' : 'Add to favorites',
                    onPressed: () => toggle(meal),
                    icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: Colors.red, size: 30),
                  ),
                ],
              ),
              Text('Category: ${meal.category}  •  Area: ${meal.area}'),
              const SizedBox(height: 20),
              Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              ...meal.ingredients.map((item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(children: [const Icon(Icons.check_circle_outline, size: 18), const SizedBox(width: 8), Expanded(child: Text(item))]),
              )),
              const SizedBox(height: 20),
              Text('Cooking Instructions', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(meal.instructions, style: const TextStyle(height: 1.5)),
            ],
          );
        },
      ),
    );
  }
}
