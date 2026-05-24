import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEPipelinePage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEPipelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardLayout(
      title: 'Pipeline',
      sidebarItems: NavConstants.smeSidebarItems,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            _buildPipelineColumn(context, 'Applied', 5),
            _buildPipelineColumn(context, 'Interview', 3),
            _buildPipelineColumn(context, 'Offered', 1),
            _buildPipelineColumn(context, 'Hired', 8),
          ],
        ),
      ),
    );
  }

  Widget _buildPipelineColumn(BuildContext context, String title, int count) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${title} (${count})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            count,
            (i) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text('Applicant ${i}'),
                subtitle: const Text('3 days ago'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
