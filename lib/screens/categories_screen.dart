import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../models/expense.dart';
import '../widgets/category_chips.dart';
import '../widgets/expense_tile.dart';

class CategoriesScreen extends StatelessWidget{
  final List<Expense> expenses;
  const CategoriesScreen({super.key, required  this.expenses});
  int _totalFor(String category){
    int total =0;
    for (final e in expenses){
      if(e.category == category) total += e.amount;
  
    }
    return total;

  }
@override

  Widget build(BuildContext content){
    final names = categories.sublist(1); // Skips All and starts from food, since it works on  the category chips.
    return Scaffold(
      appBar: AppBar(title: const Text("Categories"),),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: names.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12
        ),
        itemBuilder: (context, index){
          final name = names[index];
          return Card(
            child: InkWell(
              onTap: () => Navigator.pop(context,),
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconFor(name), size: 40,),
              const SizedBox(height: 8,),
              Text(name,
              style: Theme.of(context).textTheme.titleMedium),
               Text(formatIqd(_totalFor(name))),
            ], 
             )
          )
          );
        }
    ),
    );

  }

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }

} 

// column should always have children because coulmn cant ever have one child its always children 