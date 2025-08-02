import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isAgent = false;
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController agentIdController = TextEditingController();
  final TextEditingController agentPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(children: [
          ToggleButtons(
            isSelected: [!isAgent, isAgent],
            onPressed: (index) {
              setState(() => isAgent = index == 1);
            },
            borderRadius: BorderRadius.circular(8),
            selectedColor: Colors.white,
            fillColor: Colors.purple,
            color: Colors.purple,
            children: const [
              Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Login as User")),
              Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Login as Agent")),
            ],
          ),
          const SizedBox(height: 24),
          if (!isAgent) ...[
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Mobile Number",
                prefixText: "+91 ",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/otp'),
              child: const Text("Send OTP"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/signup_user'),
              child: const Text("New user? Signup"),
            ),
          ] else ...[
            TextField(
              controller: agentIdController,
              decoration: const InputDecoration(
                labelText: "Agent ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: agentPassController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/home_agent'),
              child: const Text("Login as Agent"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/signup_agent'),
              child: const Text("New agent? Signup"),
            ),
          ]
        ]),
      ),
    );
  }
}
