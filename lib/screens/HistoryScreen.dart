import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final List<Map<String, dynamic>> allTransactions = [
    {
      'title': 'Daily Collection',
      'amount': 1500,
      'time': '10:30 AM',
      'status': 'Success',
      'type': 'daily',
      'date': DateTime(2025, 7, 20),
    },
    {
      'title': 'Loan Repayment',
      'amount': 10000,
      'time': '11:45 AM',
      'status': 'Pending',
      'type': 'loan',
      'date': DateTime(2025, 7, 21),
    },
    {
      'title': 'Daily Collection',
      'amount': 1200,
      'time': '1:00 PM',
      'status': 'Success',
      'type': 'daily',
      'date': DateTime(2025, 7, 22),
    },
    {
      'title': 'Daily Collection',
      'amount': 50000,
      'time': '3:15 PM',
      'status': 'Failed',
      'type': 'deposit',
      'date': DateTime(2025, 7, 22),
    },
    {
      'title': 'Loan Repayment',
      'amount': 15000,
      'time': '4:45 PM',
      'status': 'Success',
      'type': 'loan',
      'date': DateTime(2025, 7, 22),
    },
  ];

  String? selectedType;
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filtered = allTransactions.where((txn) {
      final matchesType = selectedType == null || txn['type'] == selectedType;
      final matchesDate = selectedDate == null ||
          (txn['date'] as DateTime).year == selectedDate!.year &&
              (txn['date'] as DateTime).month == selectedDate!.month &&
              (txn['date'] as DateTime).day == selectedDate!.day;
      return matchesType && matchesDate;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedType,
                    hint: const Text("Filter by Type"),
                    onChanged: (val) => setState(() => selectedType = val),
                    items: const [
                      DropdownMenuItem(value: "daily", child: Text("Daily Collection")),
                      DropdownMenuItem(value: "loan", child: Text("Loan Repayment")),
                      DropdownMenuItem(value: "deposit", child: Text("Fixed Deposit")),
                    ],
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) setState(() => selectedDate = picked);
                  },
                ),
              ],
            ),
          ),
          if (selectedDate != null || selectedType != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (selectedType != null)
                    Chip(
                      label: Text('Type: $selectedType'),
                      onDeleted: () => setState(() => selectedType = null),
                    ),
                  const SizedBox(width: 8),
                  if (selectedDate != null)
                    Chip(
                      label: Text('Date: ${DateFormat('dd/MM/yyyy').format(selectedDate!)}'),
                      onDeleted: () => setState(() => selectedDate = null),
                    ),
                ],
              ),
            ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text("No transactions found."))
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final txn = filtered[index];
                final typeColor = _getTypeColor(txn['type'] as String);
                final statusColor = _getStatusColor(txn['status'] as String);
                final txnDate = DateFormat('dd MMM yyyy').format(txn['date'] as DateTime);

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: typeColor.withOpacity(0.1),
                          child: Icon(Icons.payment, color: typeColor),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                txn['title'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$txnDate · ${txn['time']} · ₹${txn['amount']}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          txn['status'],
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'daily':
        return Colors.blue;
      case 'loan':
        return Colors.deepOrange;
      case 'deposit':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Success':
        return Colors.green.shade600;
      case 'Pending':
        return Colors.orange.shade600;
      case 'Failed':
        return Colors.red.shade600;
      default:
        return Colors.grey;
    }
  }
}
