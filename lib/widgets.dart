import 'package:material_ui/material_ui.dart';
import 'dessert.dart';

class CategoryDropdownWidget extends StatelessWidget {
final Function(String) updateCategory;
const CategoryDropdownWidget({required this.updateCategory,super.key});

@override 
Widget build(BuildContext context){
return DropdownMenu(
width:280 ,
initialSelection : categories[0],
onSelected:(val){
updateCategory(val as String);
},
dropdownMenuEntries:[
DropdownMenuEntry(value : 'Dessert', label:'Dessert'),
DropdownMenuEntry(value : 'Beverage', label:'Beverage'),
],
);
}
}

class TimeRadioWidget extends StatelessWidget {
final String selectedTime;
final Function(String) updateTime;
const TimeRadioWidget({
required this.selectedTime,
required this.updateTime,
super.key
});

  @override
Widget build(BuildContext context){
return Row(
mainAxisAlignment : MainAxisAlignment.center,
children : [
Radio(
value : 'Under 30 min',
groupValue : selectedTime,
activeColor : Colors.pink ,
onChanged : (val){
updateTime(val as String);
},
),
const Text('Under 30 min ', style : TextStyle(fontSize: 16)),
const SizedBox(width: 10,),
Radio(value : 'Any Time',
groupValue : selectedTime,
activeColor: Colors.pinkAccent,
onChanged: (val){
  updateTime(val as String);
},),
const Text('Any Time' , style: TextStyle(fontSize:16)),
],
    );
  }
}

class IngredientCheckboxWidget extends StatelessWidget {
  final String name;
  final bool isChecked;
  final Function(bool) onToggle;

  const IngredientCheckboxWidget({
    required this.name,
    required this.isChecked,
    required this.onToggle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155.0,
      child: Row(
        children: [
          Checkbox(
            value: isChecked,
            activeColor: Colors.pink,
            onChanged: (bool? value) {
              onToggle(value as bool);
            },
          ),
          Text(name, style: const TextStyle(fontSize: 16.0)),
        ],
      ),
    );
  }
}

class ResultCardWidget extends StatelessWidget {
  final Dessert dessert;
  final int matchPercentage;
  final String missingText;

  const ResultCardWidget({
    required this.dessert,
    required this.matchPercentage,
    required this.missingText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.0,
      color: Colors.pink[50],
      child: Row(
        children: [
          Image.asset(
            dessert.image,
            width: 100.0,
            height: 100.0,
          ),
          const SizedBox(width: 12.0),
          Column(
            children: [
              Text(
                '${dessert.name} ($matchPercentage%)',
                style: const TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6.0),
              SizedBox(
                width: 190.0,
                child: Text(
                  'Missing: $missingText',
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.pink,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}