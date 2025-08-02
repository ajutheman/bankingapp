import 'package:flutter/material.dart';

import 'BankingScreen.dart';
import 'HistoryScreen.dart';
import 'ProfileScreen.dart';
import 'ServiceDetailsScreen.dart';

class HomeUserScreen extends StatefulWidget {
  const HomeUserScreen({super.key});

  @override
  State<HomeUserScreen> createState() => _HomeUserScreenState();
}

class _HomeUserScreenState extends State<HomeUserScreen> {
  int _currentIndex = 0;

  final List<_ServiceItem> services = const [
    _ServiceItem('Fixed Deposit', Icons.savings),
    _ServiceItem('Daily Collection', Icons.savings),
    _ServiceItem('Recurring Deposit', Icons.account_balance_wallet),
    _ServiceItem('Health Insurance', Icons.health_and_safety),
    _ServiceItem('Credit Card', Icons.credit_card),
    _ServiceItem('Home Loan', Icons.house),
    _ServiceItem('Annual Plan', Icons.event_note),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: _getBodyForTab(_currentIndex),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddMoneyDialog(context),
        backgroundColor: Colors.purple,
        icon: const Icon(Icons.add),
        label: const Text("Add Money"),
      ),
    );
  }

  Widget _getBodyForTab(int index) {
    switch (index) {
      case 0:
        return _buildDashboard(context);
      case 1:
        return const BankingScreen();
      case 2:
        return const HistoryScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const Center(child: Text("Unknown Tab"));
    }
  }

  Widget _buildDashboard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.purple,
                  child: Icon(Icons.person, color: Colors.white)),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello Anas 👋',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Welcome Back', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const Spacer(),
              IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none, color: Colors.purple)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Services For You',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              itemCount: services.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final service = services[index];
                return Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ServiceDetailsScreen(
                            title: service.title,
                            icon: service.icon,
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(service.icon, size: 40, color: Colors.purple),
                        const SizedBox(height: 10),
                        Text(service.title, textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (i) {
        setState(() => _currentIndex = i);
      },
      selectedItemColor: Colors.purple,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(
            icon: Icon(Icons.account_balance), label: 'Banking'),

        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }

  void _showAddMoneyDialog(BuildContext context) {
    final amountController = TextEditingController();
    final notesController = TextEditingController();
    String? selectedPurposeType;
    String? selectedPaymentMethod;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text("Request Collection"),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Real-Time Clock
                    StreamBuilder<DateTime>(
                      stream: Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now()),
                      builder: (context, snapshot) {
                        final now = snapshot.data ?? DateTime.now();
                        final date = "${now.day}/${now.month}/${now.year}";
                        final time = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Current Date: $date", style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text("Current Time: $time", style: const TextStyle(color: Colors.grey)),
                            const SizedBox(height: 12),
                          ],
                        );
                      },
                    ),

                    // Amount
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Amount",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Purpose Type Dropdown
                    DropdownButtonFormField<String>(
                      value: selectedPurposeType,
                      items: [
                        "Loan Repayment",
                        "Daily Collection",
                        // "Fixed Deposit"
                      ].map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      decoration: const InputDecoration(
                        labelText: "Purpose",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) {
                        setState(() {
                          selectedPurposeType = val;
                        });
                      },
                    ),
                    const SizedBox(height: 12),

                    // Payment Method Dropdown
                    DropdownButtonFormField<String>(
                      value: selectedPaymentMethod,
                      items: [
                        "UPI",
                        "Cash",
                      ].map((method) {
                        return DropdownMenuItem(
                          value: method,
                          child: Text(method),
                        );
                      }).toList(),
                      decoration: const InputDecoration(
                        labelText: "Payment Type",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) {
                        setState(() {
                          selectedPaymentMethod = val;
                        });
                      },
                    ),
                    const SizedBox(height: 12),

                    // Notes
                    TextField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: "Notes (optional)",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = amountController.text.trim();
                if (amount.isEmpty || selectedPurposeType == null || selectedPaymentMethod == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all mandatory fields")),
                  );
                  return;
                }

                final timestamp = DateTime.now();
                final formattedTime =
                    "${timestamp.day}/${timestamp.month}/${timestamp.year} "
                    "${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}:${timestamp.second.toString().padLeft(2, '0')}";

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Request submitted:\n"
                          "₹$amount for $selectedPurposeType via $selectedPaymentMethod\n"
                          "Timestamp: $formattedTime",
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }




}

class _ServiceItem {
  final String title;
  final IconData icon;
  const _ServiceItem(this.title, this.icon);
}
