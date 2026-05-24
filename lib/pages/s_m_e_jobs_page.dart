import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEJobsPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEJobsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Job Postings',
      sidebarItems: NavConstants.smeSidebarItems,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ...List.generate(
            5,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Senior Developer Role #${i}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Posted on Oct 20, 2023 • 12 Applicants'),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text('View Applicants'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text('Edit Job'),
                        ),
                      ],
                    ),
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
