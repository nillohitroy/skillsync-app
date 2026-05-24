import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class StudentWorkspacePage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const StudentWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Workspace',
      sidebarItems: NavConstants.studentSidebarItems,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Active Projects',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            3,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Mobile App Design #${i}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Chip(
                          label: Text('In Progress'),
                          backgroundColor: Colors.blue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Deadline: Oct 30, 2023'),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(value: 0.4 * (i + 1)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
