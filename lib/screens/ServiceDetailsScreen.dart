import 'package:flutter/material.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const ServiceDetailsScreen({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.purple,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.purple.shade100,
              child: Icon(icon, size: 60, color: Colors.purple),
            ),
            const SizedBox(height: 20),

            Text(
              title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Text(
              _getServiceDescription(title),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            _buildActionButton(
              context,
              icon: Icons.account_balance_wallet_rounded,
              label: "Add Money / Deposit",
              color: Colors.green.shade600,
              onTap: () => _showAddMoneyDialog(context),
            ),
            const SizedBox(height: 12),

            _buildActionButton(
              context,
              icon: Icons.assignment,
              label: "View Existing Plans",
              color: Colors.blue.shade600,
              onTap: () => _showExistingPlans(context),
            ),
            const SizedBox(height: 12),

            _buildActionButton(
              context,
              icon: Icons.support_agent,
              label: "Contact Support",
              color: Colors.deepOrange.shade600,
              onTap: () => _showContactSupport(context),
            ),
            const SizedBox(height: 30),

            const Divider(),
            const SizedBox(height: 10),
            const Text(
              "Note: Terms and availability of this service may vary. Please consult our team for more information.",
              style: TextStyle(fontSize: 12, color: Colors.black45),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  /// Add Money Dialog
  void _showAddMoneyDialog(BuildContext context) {
    final amountController = TextEditingController();
    final noteController = TextEditingController();
    DateTime? selectedDate;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Money / Deposit"),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Amount",
                      prefixIcon: Icon(Icons.currency_rupee),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteController,
                    decoration: const InputDecoration(
                      labelText: "Notes (optional)",
                      prefixIcon: Icon(Icons.note),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedDate == null
                              ? "Select Date"
                              : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (picked != null) {
                            setState(() {
                              selectedDate = picked;
                            });
                          }
                        },
                        icon: const Icon(Icons.calendar_month, color: Colors.purple),
                      )
                    ],
                  )
                ],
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
                if (amount.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter an amount.")),
                  );
                  return;
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Added ₹$amount to $title")),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              child: const Text("Submit"),
            )
          ],
        );
      },
    );
  }

  /// Existing Plans Bottom Sheet
  void _showExistingPlans(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$title - Existing Plans",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...List.generate(3, (index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  child: ListTile(
                    leading: const Icon(Icons.folder_open, color: Colors.purple),
                    title: Text("Plan ${index + 1}"),
                    subtitle: const Text("Details about this plan and its benefits."),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Viewing Plan ${index + 1}")),
                        );
                      },
                      child: const Text("View"),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  /// Contact Support Modal
  void _showContactSupport(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Contact Support",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.phone, color: Colors.green),
                title: const Text("Call Us"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Calling support...")),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.chat, color: Colors.blue),
                title: const Text("Chat with Us"),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Opening chat...")),
                  );
                },
              )
            ],
          ),
        );
      },
    );
  }

  String _getServiceDescription(String service) {
    switch (service) {
      case 'Fixed Deposit':
        return "Secure your savings with fixed deposit plans offering high interest rates and flexible tenures.";
      case 'Daily Collection':
        return "Save effortlessly with our doorstep daily collection service.";
      case 'Recurring Deposit':
        return "Grow wealth monthly with recurring deposits at competitive rates.";
      case 'Health Insurance':
        return "Comprehensive health cover for your family and peace of mind.";
      case 'Credit Card':
        return "Enjoy rewards, cashback, and easy payments with our credit cards.";
      case 'Home Loan':
        return "Get easy and affordable home loans for your dream house.";
      case 'Annual Plan':
        return "Annual financial plans tailored to secure your future.";
      default:
        return "Explore more about this service.";
    }
  }
}
