import 'package:flutter/material.dart';
import 'dessert.dart';
import 'widgets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String selectedCategory = 'Dessert';
  String selectedTime = 'Any time';
  List<String> selectedIngredients = [];

  List<Dessert> matchingRecipes = [];
  int currentRecipeIndex = 0;
  bool hasSearched = false;
  String statusMessage = 'Result appears here';

  void updateCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void updateTime(String time) {
    setState(() {
      selectedTime = time;
    });
  }

  void toggleIngredient(String ingredient, bool isSelected) {
    setState(() {
      if (isSelected) {
        selectedIngredients.add(ingredient);
      } else {
        selectedIngredients.remove(ingredient);
      }
    });
  }

  void findRecipe() {
    setState(() {
      hasSearched = true;
      currentRecipeIndex = 0;
      matchingRecipes = [];

      if (selectedIngredients.isEmpty) {
        statusMessage = 'Please select at least one ingredient!';
        return;
      }

      for (int i = 0; i < dessertsList.length; i++) {
        Dessert d = dessertsList[i];
        bool categoryMatch = (d.category == selectedCategory);
        bool timeMatch = (selectedTime == 'Any time') || (d.under30Min == true);

        if (categoryMatch && timeMatch) {
          matchingRecipes.add(d);
        }
      }

      for (int i = 0; i < matchingRecipes.length - 1; i++) {
        for (int j = 0; j < matchingRecipes.length - i - 1; j++) {
          int score1 = matchingRecipes[j].getMatchPercentage(selectedIngredients);
          int score2 = matchingRecipes[j + 1].getMatchPercentage(selectedIngredients);
          if (score1 < score2) {
            Dessert temp = matchingRecipes[j];
            matchingRecipes[j] = matchingRecipes[j + 1];
            matchingRecipes[j + 1] = temp;
          }
        }
      }

      if (matchingRecipes.isEmpty) {
        statusMessage = 'No recipes found for this selection.';
      }
    });
  }

  void showAnotherRecipe() {
    setState(() {
      if (matchingRecipes.isNotEmpty) {
        currentRecipeIndex = (currentRecipeIndex + 1) % matchingRecipes.length;
      }
    });
  }

  Widget buildIngredientRow(int index1, int index2) {
    String ing1 = allIngredients[index1];
    String ing2 = allIngredients[index2];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IngredientCheckboxWidget(
          name: ing1,
          isChecked: selectedIngredients.contains(ing1),
          onToggle: (val) => toggleIngredient(ing1, val),
        ),
        IngredientCheckboxWidget(
          name: ing2,
          isChecked: selectedIngredients.contains(ing2),
          onToggle: (val) => toggleIngredient(ing2, val),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("What's Baking?"),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 15.0),
            CategoryDropdownWidget(updateCategory: updateCategory),
            const SizedBox(height: 15.0),

            buildIngredientRow(0, 4), // Semolina | Milk
            buildIngredientRow(1, 5), // Sugar    | Flour
            buildIngredientRow(2, 6), // Butter   | Eggs
            buildIngredientRow(3, 7), // Rose Water | Pistachio

            const SizedBox(height: 10.0),
            TimeRadioWidget(
              selectedTime: selectedTime,
              updateTime: updateTime,
            ),
            const SizedBox(height: 15.0),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: findRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Find recipe',
                    style: TextStyle(fontSize: 18.0),
                  ),
                ),
                const SizedBox(width: 15.0),
                ElevatedButton(
                  onPressed: showAnotherRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.pink,
                  ),
                  child: const Text(
                    'Another',
                    style: TextStyle(fontSize: 18.0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25.0),

            if (!hasSearched || matchingRecipes.isEmpty)
              Text(
                statusMessage,
                style: const TextStyle(fontSize: 16.0, color: Colors.grey),
              )
            else
              ResultCardWidget(
                dessert: matchingRecipes[currentRecipeIndex],
                matchPercentage: matchingRecipes[currentRecipeIndex]
                    .getMatchPercentage(selectedIngredients),
                missingText: matchingRecipes[currentRecipeIndex]
                    .getMissingIngredients(selectedIngredients),
              ),
          ],
        ),
      ),
    );
  }
}