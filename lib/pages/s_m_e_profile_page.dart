import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/globals/app_state.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class SMEProfilePage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const SMEProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppState.of(context).currentUser;
    return DashboardLayout(
      title: 'Company Profile',
      sidebarItems: NavConstants.smeSidebarItems,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(user?.profileImageUrl ?? ''),
            ),
            const SizedBox(height: 16),
            Text(
              user?.fullName ?? '',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Text('Acme Corp', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.business_outlined),
              title: const Text('Edit Company Info'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.people_outline),
              title: const Text('Manage Team'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
