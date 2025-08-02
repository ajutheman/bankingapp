import 'package:flutter/material.dart';
import 'approve_payments_screen.dart';
import 'service_detail_screen.dart';

class AgentServicesScreen extends StatelessWidget {
  const AgentServicesScreen({super.key});

  final List<_AgentServiceItem> agentServices = const [
    _AgentServiceItem('Collect Payment', Icons.payments),
    _AgentServiceItem('Approve Pending Payments', Icons.assignment_turned_in),
    _AgentServiceItem('Submit to Bank', Icons.account_balance),
    _AgentServiceItem('KYC Approvals', Icons.verified_user),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agent Services"),
        backgroundColor: Colors.purple,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: agentServices.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final service = agentServices[index];
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              onTap: () {
                if (service.title == 'Approve Pending Payments') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ApprovePaymentsScreen(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ServiceDetailScreen(service: service.title),
                    ),
                  );
                }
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
    );
  }
}

class _AgentServiceItem {
  final String title;
  final IconData icon;
  const _AgentServiceItem(this.title, this.icon);
}
