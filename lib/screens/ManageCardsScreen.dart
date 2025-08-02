import 'package:flutter/material.dart';

class ManageCardsScreen extends StatelessWidget {
  const ManageCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> cards = [
      {'type': 'Credit Card', 'number': '**** **** **** 1234'},
      {'type': 'Debit Card', 'number': '**** **** **** 5678'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Cards'),
        backgroundColor: Colors.purple,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: cards.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            child: ListTile(
              leading: const Icon(Icons.credit_card, color: Colors.purple),
              title: Text(cards[index]['type']!),
              subtitle: Text(cards[index]['number']!),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$value on ${cards[index]['type']}')),
                  );
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'View Details', child: Text('View Details')),
                  const PopupMenuItem(value: 'Block Card', child: Text('Block Card')),
                  const PopupMenuItem(value: 'Replace Card', child: Text('Replace Card')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
