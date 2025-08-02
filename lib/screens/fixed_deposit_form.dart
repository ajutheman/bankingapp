import 'package:flutter/material.dart';

class FixedDepositForm extends StatefulWidget {
  @override
  State<FixedDepositForm> createState() => _FixedDepositFormState();
}

class _FixedDepositFormState extends State<FixedDepositForm> {
  final _formKey = GlobalKey<FormState>();

  String? selectedBranch;
  String? selectedPlan;
  String? selectedPaymentType;
  final plans = ['1 Year 5%', '5 Years 8%'];
  final paymentTypes = ['UPI', 'CASH'];

  bool showCash = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fixed Deposit', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.purple),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 10),
            Center(
              child: Column(
                children: const [
                  Text('Please Fill the Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur dipis cing elit, sed am, quis nostrucitation ullamco',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            _buildTextField(label: "Membership ID"),
            _buildTextField(label: "First Name"),
            _buildTextField(label: "Last Name"),
            _buildTextField(label: "Email ID", keyboardType: TextInputType.emailAddress),

            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildStaticField(label: "10-10-2000")),
                const SizedBox(width: 16),
                Expanded(child: _buildStaticField(label: "Male")),
              ],
            ),

            const SizedBox(height: 20),
            const Text('Select Branch'),
            const SizedBox(height: 8),
            _buildDropdown(
              value: selectedBranch,
              hint: 'Select Branch',
              items: ['Main Branch', 'City Branch'],
              onChanged: (val) => setState(() => selectedBranch = val),
            ),

            const SizedBox(height: 20),
            _buildTextField(label: 'Select Plan*'),
            _buildDropdown(
              value: selectedPlan,
              hint: 'Choose Plan',
              items: plans,
              onChanged: (val) => setState(() => selectedPlan = val),
            ),

            const SizedBox(height: 20),
            const Text(
              "Do you have a Referral code? Enter your Agent’s Referral code here.",
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            _buildTextField(
              label: "Referral Code",
              onChanged: (val) => setState(() => showCash = val.trim().isNotEmpty),
            ),

            const SizedBox(height: 20),
            _buildTextField(label: 'Payment Type*'),
            _buildDropdown(
              value: selectedPaymentType,
              hint: 'Choose Payment Type',
              items: showCash ? paymentTypes : ['UPI'],
              onChanged: (val) => setState(() => selectedPaymentType = val),
            ),

            const SizedBox(height: 10),
            const Text(
              "*Cash option is available only if you have a referral code",
              style: TextStyle(fontStyle: FontStyle.italic, fontSize: 12),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Submit logic
                  }
                },
                child: const Text("Continue", style: TextStyle(fontSize: 16)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, TextInputType? keyboardType, Function(String)? onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        onChanged: onChanged,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Enter $label',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildStaticField({required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(label),
    );
  }

  Widget _buildDropdown({String? value, required String hint, required List<String> items, required ValueChanged<String?> onChanged}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        hint: Text(hint),
        decoration: const InputDecoration(border: InputBorder.none),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
