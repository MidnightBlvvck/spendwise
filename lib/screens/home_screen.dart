import 'package:flutter/material.dart';
import 'package:spendwise/models/expense.dart';
import 'package:spendwise/widgets/category_chips.dart';
import 'package:spendwise/widgets/expense_list.dart';
import 'package:spendwise/widgets/summary_card.dart';
import 'expense_details_screen.dart';

class HomeScreen extends StatefulWidget{
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({super.key, required this.isDark, required this.onToggleTheme});
@override
 State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen>{
final List<Expense>  _expenses =[...sampleExpenses];
String _category = 'All';

@override
void initState(){
  
  super.initState();
  print('iniState: HomeScreen Created');
}

void _addExpense(){
  setState(() {
    
  
 _expenses.insert(0, Expense(title: 'Coffee', amount: 2000, category: 'Drink', date: DateTime.now()),);
  print('Added! Now ${_expenses.length} expenses');

  });
}

void _deleteExpense(Expense expense){
  setState(() {
    _expenses.remove(expense);
  });
}
void _selectCategory(String category){
  setState(() {
    _category = category; 
  });
}
List <Expense> _filtered(){
  if(_category == 'All') return _expenses;
  final result = <Expense> [];
  for(final e in _expenses){
    if(e.category == _category) result.add(e);
  }
return result;
}



// Opens the details screen and waits until the user comes back.
Future<void> _openDetails(Expense expense) async {
  final deleted = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => ExpenseDetailsScreen(expense: expense),
    ),
  );
  if (deleted == true) {
    _deleteExpense(expense);
  }
}
  @override
  Widget build(BuildContext context){
    final visibile = _filtered();
    final chips = CategoryChips(selected: _category, onSelected: _selectCategory);
    final card = SummaryCard(total: totalOf(visibile));
    final list = ExpenseList(expenses: visibile, onTap: _openDetails,);

  return Scaffold(
    appBar: AppBar(
      title: const Text('SpendWise'),
      actions: [
        IconButton(
          icon: const Icon(Icons.info_outline),
          onPressed: () {
            Navigator.pushNamed(context, '/about');
          },
        ),
        IconButton(
          icon: Icon(
          widget.isDark ? Icons.light_mode : Icons.dark_mode),
          onPressed: widget.onToggleTheme)
      ],
    ),
    body: LayoutBuilder(
      builder: (context, constraints){    
     
      if (constraints.maxWidth < 600){
 return Column(
        children: [card,chips, Expanded(child: list)],
      );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [SizedBox(width: 360,child: Column(children: [card,chips],),),
        Expanded(child: list,)],
      );
    }),
            floatingActionButton: FloatingActionButton(
              onPressed: _addExpense,
              child: const Icon(Icons.add),
            ),
          );

   
  
}}