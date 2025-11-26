import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealItem extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealItem({required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Expanded(child: Image.network(meal.thumbnail, fit: BoxFit.cover)),
          SizedBox(height: 5),
          Text(meal.name, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
