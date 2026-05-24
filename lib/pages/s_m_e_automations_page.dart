import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEAutomationsPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEAutomationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Automations',
      sidebarItems: NavConstants.smeSidebarItems,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Workflows',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('New Automation'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...List.generate(
            3,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: SwitchListTile(
                title: Text('Auto-reply to applicants #${i}'),
                subtitle: const Text(
                  'Triggered when a new application is received',
                ),
                value: true,
                onChanged: (v) {},
                secondary: const Icon(Icons.bolt, color: Colors.amber),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
