import 'package:flutter/material.dart';

class DepositServicesScreen extends StatefulWidget {
  const DepositServicesScreen({super.key});

  @override
  State<DepositServicesScreen> createState() => _DepositServicesScreenState();
}

class _DepositServicesScreenState extends State<DepositServicesScreen> {
  final membershipIdController = TextEditingController();
  final amountController = TextEditingController();
  final referralCodeController = TextEditingController();

  String? selectedPlan;
  String? selectedPaymentType;

  final plans = ['1 Year - 5%', '3 Years - 6.5%', '5 Years - 8%'];
  final paymentTypes = ['UPI', 'CASH'];

  bool hasReferral = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Deposit Application"),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField("Membership ID", membershipIdController),
            _buildTextField("Amount (₹)", amountController, TextInputType.number),

            const SizedBox(height: 16),
            const Text("Select Deposit Plan"),
            const SizedBox(height: 6),
            _buildDropdown(plans, selectedPlan, (val) {
              setState(() => selectedPlan = val);
            }),

            const SizedBox(height: 16),
            const Text("Referral Code (optional)"),
            _buildTextField("Referral Code", referralCodeController, TextInputType.text, (val) {
              setState(() {
                hasReferral = val.trim().isNotEmpty;
              });
            }),

            const SizedBox(height: 16),
            const Text("Select Payment Method"),
            const SizedBox(height: 6),
            _buildDropdown(hasReferral ? paymentTypes : ['UPI'], selectedPaymentType, (val) {
              setState(() => selectedPaymentType = val);
            }),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/final_approval'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Submit Application"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      [TextInputType type = TextInputType.text, Function(String)? onChanged]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: type,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildDropdown(List<String> items, String? value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        icon: const Icon(Icons.arrow_drop_down),
        decoration: const InputDecoration(border: InputBorder.none),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
