import 'package:flutter/material.dart';
import 'recipes.dart';
import 'details.dart';
import 'theme_button.dart';
import 'color_button.dart';
import 'constants.dart';

class HomePage extends StatefulWidget {
  final Function(bool) changeThemeMode;
  final Function(int) changeColor;
  final ColorSelection selectedColor;

  const HomePage({
    super.key,
    required this.changeThemeMode,
    required this.changeColor,
    required this.selectedColor,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tabIndex = 0;

  final List<NavigationDestination> destinations = const [
    NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Recipes'),
    NavigationDestination(icon: Icon(Icons.abc), label: 'Tab2'),
    NavigationDestination(icon: Icon(Icons.abc), label: 'Tab3'),
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    // 🔥 TAB 1: Recipe List
    Widget recipeList = ListView.builder(
      itemCount: Recipe.listOfRecipes.length,
      itemBuilder: (context, index) {
        final recipe = Recipe.listOfRecipes[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Details(recipe: recipe),
              ),
            );
          },
          child: Card(
            margin: const EdgeInsets.all(10),
            color: color.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(recipe.imageUrl, fit: BoxFit.cover),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    recipe.name,
                    style: TextStyle(
                      fontSize: 18,
                      color: color.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    // 🔥 TAB 2: Green Screen
    Widget greenScreen = Container(
      color: Colors.green,
      child: const Center(
        child: Text(
          "Green Screen",
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
      ),
    );

    // 🔥 TAB 3: Red Screen
    Widget redScreen = Container(
      color: Colors.red,
      child: const Center(
        child: Text(
          "Red Screen",
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
      ),
    );

    final pages = [recipeList, greenScreen, redScreen];

    return Scaffold(
      backgroundColor: color.background,
      appBar: AppBar(
        title: const Text("Recipe App"),
        backgroundColor: color.primary,
        foregroundColor: color.onPrimary,
        actions: [
          ThemeButton(changeThemeMode: widget.changeThemeMode),
          ColorButton(
            changeColor: widget.changeColor,
            colorSelected: widget.selectedColor,
          ),
        ],
      ),
      body: pages[tabIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabIndex,
        destinations: destinations,
        onDestinationSelected: (index) {
          setState(() {
            tabIndex = index;
          });
        },
      ),
    );
  }
}
