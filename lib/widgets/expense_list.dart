import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> Function(BuildContext) expensesSelector;
  const ExpenseList({super.key, required this.expensesSelector});

  @override
  Widget build(BuildContext context) {
    final items = expensesSelector(context);
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (ctx, i) {
        final e = items[i];
        return Dismissible(
          key: ValueKey(e.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
// remove via provider
// use provider to remove in real use-case
          },
          background: Container(
              padding: const EdgeInsets.only(right: 20),
              alignment: Alignment.centerRight,
              color: Colors.red,
              child: const Icon(Icons.delete_forever)),
          child: Card(
            color: const Color(0xFF111420),
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                  backgroundColor: Colors.grey[900],
                  child: Text(e.amount.toInt().toString())),
              title: Text(e.title),
              subtitle: Text(
                  '${e.date.day}/${e.date.month}/${e.date.year} • ${e.category.name}'),
              trailing: Text('₹${e.amount.toStringAsFixed(0)}'),
            ),
          ),
        );
      },
    );
  }
}
