import 'package:flutter/material.dart';
import '../models/meal_detail.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatelessWidget {
  final MealDetail meal;

  MealDetailScreen({required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.thumbnail),
            SizedBox(height: 10),

            Text(
              "Инструкции",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),

            Text(meal.instructions),
            SizedBox(height: 15),

            Text(
              "Состојки",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            ...meal.ingredients.entries
                .map((e) => Text("${e.key} - ${e.value}")),

            SizedBox(height: 15),

            if (meal.youtube != null && meal.youtube!.isNotEmpty)
              ElevatedButton(
                child: Text("YouTube видео"),
                onPressed: () async {
                  final uri = Uri.parse(meal.youtube!);

                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Не може да се отвори линкот")),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}
