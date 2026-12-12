import 'dart:async';
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  final api = MealApi();
  Timer? debounce;
  List<Meal> results = [];
  bool loading = false;
  bool searched = false;
  String? errorMessage;

  Future<void> search(String value) async {
    debounce?.cancel();
    if (value.trim().isEmpty) {
      setState(() { results = []; loading = false; searched = false; errorMessage = null; });
      return;
    }
    setState(() { loading = true; errorMessage = null; searched = true; });
    try {
      final meals = await api.searchMeals(value.trim());
      if (!mounted) return;
      setState(() { results = meals; loading = false; });
    } catch (_) {
      if (!mounted) return;
      setState(() { loading = false; errorMessage = 'Search failed. Check your internet connection and try again.'; });
    }
  }

  @override
  void dispose() {
    debounce?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Recipes')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: TextField(
            controller: controller,
            onChanged: (value) {
              debounce?.cancel();
              debounce = Timer(const Duration(milliseconds: 450), () => search(value));
            },
            decoration: InputDecoration(
              hintText: 'Type a meal name...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(icon: const Icon(Icons.clear), onPressed: () { controller.clear(); search(''); }),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        Expanded(child: Builder(builder: (_) {
          if (loading) return const Center(child: CircularProgressIndicator());
          if (errorMessage != null) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(errorMessage!, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            FilledButton(onPressed: () => search(controller.text), child: const Text('Retry')),
          ]));
          if (!searched) return const Center(child: Text('Search for a meal by name.'));
          if (results.isEmpty) return const Center(child: Text('No meals found. Try another name.'));
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: results.length,
            itemBuilder: (_, index) => MealCard(meal: results[index]),
          );
        })),
      ]),
    );
  }
}
