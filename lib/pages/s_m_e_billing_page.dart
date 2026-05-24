import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEBillingPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEBillingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Billing & Subscriptions',
      sidebarItems: NavConstants.smeSidebarItems,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Card(
            color: Theme.of(
              context,
            ).colorScheme.secondary.withValues(alpha: 0.1),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pro Plan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text('Your next billing date is Nov 1, 2023'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Manage Subscription'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Invoices',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ...List.generate(
            5,
            (i) => ListTile(
              title: Text('Invoice #${i}'),
              subtitle: Text('Oct ${i + 1}, 2023'),
              trailing: const Text('\$99.00'),
            ),
          ),
        ],
      ),
    );
  }
}
