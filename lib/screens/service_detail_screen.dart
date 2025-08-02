import 'package:flutter/material.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(service),
        backgroundColor: Colors.purple,
      ),
      body: Builder(
        builder: (innerContext) {
          if (service == 'Collect Payment') {
            return _collectPaymentForm(innerContext);
          } else if (service == 'Approve Pending Payments') {
            return _pendingPaymentsList();
          } else if (service == 'Submit to Bank') {
            return _submitToBankForm();
          } else if (service == 'KYC Approvals') {
            return _kycApprovalList();
          } else {
            return const Center(child: Text('Unknown service'));
          }
        },
      ),
    );
  }

  Widget _collectPaymentForm(BuildContext context) {
    final customerController = TextEditingController();
    final amountController = TextEditingController();
    final remarksController = TextEditingController();

    String? selectedPaymentType;
    String? selectedPurposeType;
    DateTime selectedDate = DateTime.now();

    return StatefulBuilder(
      builder: (context, setState) {
        return SingleChildScrollView(
          child: Card(
            margin: const EdgeInsets.all(16),
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Collect Payment',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: customerController,
                    decoration: const InputDecoration(
                      labelText: 'Customer ID',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 12),

                  DropdownButtonFormField<String>(
                    value: selectedPurposeType,
                    items: [
                      "Loan Repayment",
                      "Daily Collection",
                      // "Fixed Deposit",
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

                  TextField(
                    controller: amountController,
                    decoration: const InputDecoration(
                      labelText: 'Amount (₹)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.currency_rupee),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),

                  DropdownButtonFormField<String>(
                    value: selectedPaymentType,
                    decoration: const InputDecoration(
                      labelText: 'Payment Type',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.payment),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                      DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                      DropdownMenuItem(value: 'Bank Transfer', child: Text('Bank Transfer')),
                    ],
                    onChanged: (val) {
                      setState(() {
                        selectedPaymentType = val;
                      });
                    },
                  ),
                  const SizedBox(height: 12),

                  // Timestamp Display (Read-only)
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.purple),
                      const SizedBox(width: 10),
                      Text(
                        "Time: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year} "
                            "${selectedDate.hour.toString().padLeft(2, '0')}:${selectedDate.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: remarksController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Remarks (optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.comment),
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final customerId = customerController.text.trim();
                        final amount = amountController.text.trim();
                        final remarks = remarksController.text.trim();
                        final now = DateTime.now();

                        if (customerId.isEmpty || amount.isEmpty || selectedPaymentType == null || selectedPurposeType == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please fill all required fields.")),
                          );
                          return;
                        }

                        final formattedTime =
                            "${now.day}/${now.month}/${now.year} "
                            "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Payment Submitted\n"
                                  "Customer: $customerId\n"
                                  "Amount: ₹$amount for $selectedPurposeType via $selectedPaymentType\n"
                                  "Time: $formattedTime\n"
                                  "${remarks.isNotEmpty ? 'Remarks: $remarks' : ''}",
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.send),
                      label: const Text('Submit Payment'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _pendingPaymentsList() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.pending, color: Colors.purple),
            title: Text('Payment #${index + 1}'),
            subtitle: const Text('Customer: 12345 | Amount: ₹500'),
            trailing: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Approve'),
            ),
          ),
        );
      },
    );
  }

  Widget _submitToBankForm() {
    final amountController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Submit collected amount to bank.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: amountController,
            decoration: const InputDecoration(
              labelText: 'Amount to Submit',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.account_balance),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            child: const Text('Submit to Bank'),
          )
        ],
      ),
    );
  }

  Widget _kycApprovalList() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: const Icon(Icons.verified_user, color: Colors.purple),
            title: Text('Customer #${index + 1}'),
            subtitle: const Text('KYC Pending'),
            trailing: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Approve KYC'),
            ),
          ),
        );
      },
    );
  }
}
