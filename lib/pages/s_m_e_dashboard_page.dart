import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEDashboardPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'SME Dashboard',
      sidebarItems: NavConstants.smeSidebarItems,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Business Overview',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Open Jobs',
                    '5',
                    Icons.business_center,
                    Colors.indigo,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Total Spent',
                    '\$4,500',
                    Icons.payments,
                    Colors.purple,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Success Rate',
                    '98%',
                    Icons.trending_up,
                    Colors.teal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              'Active Pipeline',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text('Candidate Name ${index}'),
                    subtitle: Text('Applying for: Role ${index}'),
                    trailing: const Chip(label: Text('Reviewing')),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
