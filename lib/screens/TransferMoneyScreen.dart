import 'package:flutter/material.dart';

class TransferMoneyScreen extends StatelessWidget {
  const TransferMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accountController = TextEditingController();
    final amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transfer Money'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recipient Account Number'),
            const SizedBox(height: 4),
            TextField(
              controller: accountController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter account number',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            const Text('Amount'),
            const SizedBox(height: 4),
            TextField(
              controller: amountController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter amount',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final account = accountController.text.trim();
                  final amount = amountController.text.trim();
                  if (account.isEmpty || amount.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please fill all fields')),
                    );
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('₹$amount transferred to $account')),
                  );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, padding: const EdgeInsets.all(14)),
                child: const Text('Transfer'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
