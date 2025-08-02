import 'package:flutter/material.dart';

import 'BankingScreen.dart';
// import 'banking_screen.dart'; // for the BankingService enum

class BankingDetailScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final BankingService service;

  const BankingDetailScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.purple.shade50,
              child: Icon(icon, size: 40, color: Colors.purple),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildServiceContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceContent(BuildContext context) {
    switch (service) {
      case BankingService.viewBalance:
        return Column(
          children: const [
            Text(
              'Your Current Balance',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              '₹ 1,24,580.75',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
            ),
          ],
        );

      case BankingService.transferMoney:
        return _buildTransferForm(context);

      case BankingService.downloadStatements:
        return _buildStatementsList();

      case BankingService.manageCards:
        return _buildManageCards();

      default:
        return const Text('No specific content available for this service.');
    }
  }

  Widget _buildTransferForm(BuildContext context) {
    final amountController = TextEditingController();
    final accountController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Transfer Money',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: accountController,
          decoration: const InputDecoration(
            labelText: 'Recipient Account',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Amount',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Transfer submitted')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            child: const Text('Submit Transfer'),
          ),
        )
      ],
    );
  }

  Widget _buildStatementsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Statements',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                leading: const Icon(Icons.description, color: Colors.purple),
                title: Text('Statement ${index + 1}'),
                subtitle: const Text('Downloaded: PDF'),
                trailing: const Icon(Icons.download),
              ),
            );
          },
        )
      ],
    );
  }

  Widget _buildManageCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your Cards',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.credit_card, color: Colors.purple),
                title: const Text('Visa Credit Card'),
                subtitle: const Text('Active'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('Block'),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.credit_card, color: Colors.purple),
                title: const Text('Master Debit Card'),
                subtitle: const Text('Active'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('Block'),
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}
