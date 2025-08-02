import 'package:flutter/material.dart';
import 'banking_detail_screen.dart';

enum BankingService {
  viewBalance,
  transferMoney,
  downloadStatements,
  manageCards,
}

class BankingScreen extends StatelessWidget {
  const BankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banking'),
        backgroundColor: Colors.purple,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Banking Services',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Access all your banking features in one place.',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 20),

            _buildSectionHeader('Account'),
            _buildServiceCard(
              context,
              icon: Icons.account_balance_wallet,
              title: 'View Account Balance',
              description: 'Check your account & savings balance in real time.',
              service: BankingService.viewBalance,
            ),

            _buildSectionHeader('Transactions'),
            _buildServiceCard(
              context,
              icon: Icons.swap_horiz,
              title: 'Transfer Money',
              description: 'Send money to other accounts securely and quickly.',
              service: BankingService.transferMoney,
            ),
            _buildServiceCard(
              context,
              icon: Icons.receipt_long,
              title: 'Download Statements',
              description: 'View and download account statements.',
              service: BankingService.downloadStatements,
            ),

            _buildSectionHeader('Cards'),
            _buildServiceCard(
              context,
              icon: Icons.credit_card,
              title: 'Manage Cards',
              description: 'View, block, or request new credit & debit cards.',
              service: BankingService.manageCards,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildServiceCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String description,
        required BankingService service,
      }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BankingDetailScreen(
                service: service,
                title: title,
                icon: icon,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.purple.shade50,
                child: Icon(icon, size: 28, color: Colors.purple),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
