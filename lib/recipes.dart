class Ingredients {
  int amount;
  String name;
  String unit;

  Ingredients({required this.amount, required this.unit, required this.name});
}

class Recipe {
  String name;
  String imageUrl;
  List<Ingredients> ingredients;

  Recipe(
      {required this.name, required this.imageUrl, required this.ingredients});

  static List<Recipe> listOfRecipes = [
    Recipe(
      name: "Tea",
      imageUrl: "assets/images/tea.jpg",
      ingredients: [
        Ingredients(amount: 2, unit: "tsp", name: "Sugar"),
        Ingredients(amount: 1, unit: "cup", name: "milk"),
        Ingredients(amount: 1, unit: "cup", name: "water"),
      ],
    ),
    Recipe(
      name: "Omelette",
      imageUrl: "assets/images/omelette.jpg",
      ingredients: [
        Ingredients(amount: 2, unit: "pcs", name: "eggs"),
        Ingredients(amount: 1, unit: "pinch", name: "salt"),
        Ingredients(amount: 1, unit: "tbsp", name: "oil"),
      ],
    ),
    Recipe(
      name: "Pancakes",
      imageUrl: "assets/images/pancake.jpg",
      ingredients: [
        Ingredients(amount: 1, unit: "cup", name: "flour"),
        Ingredients(amount: 1, unit: "cup", name: "milk"),
        Ingredients(amount: 1, unit: "pcs", name: "egg"),
        Ingredients(amount: 2, unit: "tbsp", name: "sugar"),
      ],
    ),
    Recipe(
      name: "Salad",
      imageUrl: "assets/images/salaad.jpg",
      ingredients: [
        Ingredients(amount: 1, unit: "cup", name: "lettuce"),
        Ingredients(amount: 1, unit: "pcs", name: "tomato"),
        Ingredients(amount: 1, unit: "pcs", name: "cucumber"),
        Ingredients(amount: 1, unit: "tbsp", name: "olive oil"),
      ],
    ),
    Recipe(
      name: "Club Sandwich",
      imageUrl: "assets/images/club_sandwich.jpg",
      ingredients: [
        Ingredients(amount: 3, unit: "slices", name: "bread"),
        Ingredients(amount: 2, unit: "tbsp", name: "mayonnaise"),
        Ingredients(
            amount: 1, unit: "pcs", name: "chicken breast (grilled/boiled)"),
        Ingredients(amount: 1, unit: "pcs", name: "egg (boiled)"),
        Ingredients(amount: 2, unit: "leaves", name: "lettuce"),
        Ingredients(amount: 1, unit: "pcs", name: "tomato"),
        Ingredients(amount: 1, unit: "tbsp", name: "butter"),
        Ingredients(amount: 1, unit: "pinch", name: "salt"),
        Ingredients(amount: 1, unit: "pinch", name: "black pepper"),
      ],
    )
  ];
}
