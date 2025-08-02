import 'package:flutter/material.dart';

class SignupAgentScreen extends StatefulWidget {
  const SignupAgentScreen({super.key});

  @override
  State<SignupAgentScreen> createState() => _SignupAgentScreenState();
}

class _SignupAgentScreenState extends State<SignupAgentScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final referralController = TextEditingController();
  final branchOptions = ['Main Branch', 'City Branch', 'Remote Branch'];
  String? selectedBranch;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Signup - Agent"),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Agent Registration",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: _inputDecoration("Full Name"),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: _inputDecoration("Mobile Number"),
            ),
            const SizedBox(height: 16),

            const Text("Select Branch"),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration("Branch"),
              value: selectedBranch,
              onChanged: (val) => setState(() => selectedBranch = val),
              items: branchOptions.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: referralController,
              decoration: _inputDecoration("Referral Code (optional)"),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/verification');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Continue", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
