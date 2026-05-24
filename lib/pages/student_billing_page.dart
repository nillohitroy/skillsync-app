import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class StudentBillingPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const StudentBillingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Billing',
      sidebarItems: NavConstants.studentSidebarItems,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Payment Methods',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.credit_card),
              title: const Text('Visa ending in 4242'),
              subtitle: const Text('Expires 12/24'),
              trailing: TextButton(onPressed: () {}, child: const Text('Edit')),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Billing History',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            3,
            (i) => ListTile(
              title: Text('Withdrawal #${i}'),
              subtitle: Text('Oct ${5 + i}, 2023'),
              trailing: const Text('-\$500.00'),
            ),
          ),
        ],
      ),
    );
  }
}
