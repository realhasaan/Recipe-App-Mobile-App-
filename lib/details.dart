import 'package:flutter/material.dart';
import 'recipes.dart';

class Details extends StatefulWidget {
  final Recipe recipe;

  const Details({super.key, required this.recipe});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  double multiplier = 1;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: color.background,
      appBar: AppBar(
        title: Text(widget.recipe.name),
        backgroundColor: color.primary,
        foregroundColor: color.onPrimary,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            width: double.infinity,
            child: Image.asset(
              widget.recipe.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Ingredients List",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color.onBackground,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.recipe.ingredients.length,
              itemBuilder: (context, index) {
                final ingredient = widget.recipe.ingredients[index];

                return ListTile(
                  leading: Icon(Icons.circle, size: 10, color: color.primary),
                  title: Text(
                    "${(ingredient.amount * multiplier).toInt()} "
                    "${ingredient.unit} of ${ingredient.name}",
                    style: TextStyle(color: color.onBackground),
                  ),
                );
              },
            ),
          ),
          Slider(
            value: multiplier,
            min: 1,
            max: 10,
            divisions: 9,
            label: multiplier.toStringAsFixed(0),
            onChanged: (value) {
              setState(() {
                multiplier = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
