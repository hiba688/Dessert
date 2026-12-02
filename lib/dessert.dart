class Dessert {
  String name;
  String category; 
  bool under30Min; 
  List<String> ingredients;
  String image;

  Dessert({
    required this.name,
    required this.category,
    required this.under30Min,
    required this.ingredients,
    required this.image,
  });

  int getMatchPercentage(List<String> userIngredients) {
    if (ingredients.isEmpty) return 0;
    int matchedCount = 0;

    for (int i = 0; i < ingredients.length; i++) {
      if (userIngredients.contains(ingredients[i])) {
        matchedCount++;
      }
    }

    double percentage = (matchedCount / ingredients.length) * 100;
    return percentage.round();
  }

  String getMissingIngredients(List<String> userIngredients) {
    List<String> missing = [];

    for (int i = 0; i < ingredients.length; i++) {
      if (!userIngredients.contains(ingredients[i])) {
        missing.add(ingredients[i]);
      }
    }

    if (missing.isEmpty) {
      return 'None! You have everything';
    }
    return missing.join(', ');
  }
}

List<String> allIngredients = [
  'Semolina',
  'Sugar',
  'Butter',
  'Rose Water',
  'Milk',
  'Flour',
  'Eggs',
  'Pistachio',
];

List<String> categories = ['Dessert', 'Beverage'];

List<Dessert> dessertsList = [
  Dessert(
    name: 'Nammoora',
    category: 'Dessert',
    under30Min: false,
    ingredients: ['Semolina', 'Sugar', 'Butter', 'Pistachio'],
    image: 'assets/nammoura.webp',
  ),
  Dessert(
    name: 'Maamoul',
    category: 'Dessert',
    under30Min: false,
    ingredients: ['Semolina', 'Butter', 'Rose Water', 'Pistachio'],
    image: 'assets/maamoul.jpg',
  ),
  Dessert(
    name: 'Pancakes',
    category: 'Dessert',
    under30Min: true,
    ingredients: ['Flour', 'Milk', 'Eggs', 'Sugar', 'Butter'],
    image: 'assets/pancakes.webp',
  ),
  Dessert(
    name: 'Muhallebi',
    category: 'Dessert',
    under30Min: true,
    ingredients: ['Milk', 'Sugar', 'Rose Water', 'Pistachio'],
    image: 'assets/muhallebi.webp',
  ),
  Dessert(
    name: 'Sahlab',
    category: 'Beverage',
    under30Min: true,
    ingredients: ['Milk', 'Sugar', 'Rose Water', 'Pistachio'],
    image: 'assets/sahlab.webp',
  ),
  Dessert(
    name: 'Hot Milk & Butter',
    category: 'Beverage',
    under30Min: true,
    ingredients: ['Milk', 'Sugar', 'Butter'],
    image: 'assets/hotmilk.jpg',
  ),
];