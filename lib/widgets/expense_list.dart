import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'expense_tile.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  final ValueChanged <Expense> onTap;
  final ValueChanged <Expense> onDelete;


  const ExpenseList({super.key, required this.expenses, required this.onTap,required this.onDelete});

  @override
  Widget build(BuildContext context) {
  return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Recent Expenses',
            style: Theme.of(context).textTheme.titleMedium),
          ),
        Expanded(child: expenses.isEmpty ? const Center(child: Text('No Expenses Yet'),)
        : ListView.builder(
          itemCount:expenses.length,
          itemBuilder: (context,index){
       final e = expenses[index];
       return Dismissible(key: ObjectKey(e),
       direction: DismissDirection.endToStart,
       background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete,
        color: Colors.white,),
       ),
        onDismissed: (_) => onDelete(e), 
       child:  ExpenseTile(expense: e, onTap: () => onTap(e),
       )
       );
          }
        ),

            ),
  ]
  );
  }
}
