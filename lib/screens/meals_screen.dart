import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../models/meal.dart';
import '../widgets/meal_item.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  MealsScreen({required this.category});

  @override
  _MealsScreenState createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  List<Meal> meals = [];
  List<Meal> filtered = [];

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  void loadMeals() async {
    meals = await MealService.getMealsByCategory(widget.category);
    setState(() => filtered = meals);
  }

  void search(String query) async {
    if (query.isEmpty) {
      setState(() => filtered = meals);
      return;
    }

    filtered = await MealService.searchMeals(query);
    filtered = filtered.where((m) => m.name.isNotEmpty).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Пребарувај јадења...",
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemCount: filtered.length,
              itemBuilder: (_, i) => MealItem(
                meal: filtered[i],
                onTap: () async {
                  final detail =
                  await MealService.getMealDetail(filtered[i].id);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(meal: detail),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
