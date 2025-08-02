import 'package:flutter/material.dart';

class ApprovePaymentsScreen extends StatefulWidget {
  const ApprovePaymentsScreen({super.key});

  @override
  State<ApprovePaymentsScreen> createState() => _ApprovePaymentsScreenState();
}

class _ApprovePaymentsScreenState extends State<ApprovePaymentsScreen> {
  List<Map<String, dynamic>> pendingPayments = [
    {'id': 1, 'name': 'Customer A', 'amount': 500},
    {'id': 2, 'name': 'Customer B', 'amount': 1200},
    {'id': 3, 'name': 'Customer C', 'amount': 750},
  ];

  void _approvePayment(int id) {
    setState(() {
      pendingPayments.removeWhere((payment) => payment['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment Approved')),
    );
  }

  void _rejectPayment(int id) {
    setState(() {
      pendingPayments.removeWhere((payment) => payment['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment Rejected')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Approve Pending Payments'),
        backgroundColor: Colors.purple,
      ),
      body: pendingPayments.isEmpty
          ? const Center(
        child: Text('No pending payments at the moment.'),
      )
          : ListView.builder(
        itemCount: pendingPayments.length,
        itemBuilder: (context, index) {
          final payment = pendingPayments[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(payment['name']),
              subtitle: Text('Amount: ₹${payment['amount']}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle, color: Colors.green),
                    onPressed: () => _approvePayment(payment['id']),
                  ),
                  IconButton(
                    icon: const Icon(Icons.cancel, color: Colors.red),
                    onPressed: () => _rejectPayment(payment['id']),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
