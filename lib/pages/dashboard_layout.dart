import 'package:flutter/material.dart';
import 'package:skillsync/sidebar_item.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/globals/app_state.dart';
import 'package:go_router/go_router.dart';
import 'package:skillsync/user_role.dart';
import 'package:skillsync/components/ai_chat_dialog.dart';

@NowaGenerated()
class DashboardLayout extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const DashboardLayout({
    required this.child,
    required this.sidebarItems,
    required this.title,
    super.key,
  });

  final Widget child;

  final List<SidebarItem> sidebarItems;

  final String title;

  @override
  Widget build(BuildContext context) {
    final appState = AppState.of(context);
    final user = appState.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: Icon(
              appState.theme.brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: appState.toggleTheme,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'profile') {
                context.push(
                  user?.role == UserRole.student
                      ? '/student/profile'
                      : '/sme/profile',
                );
              } else if (value == 'billing') {
                context.push(
                  user?.role == UserRole.student
                      ? '/student/billing'
                      : '/sme/billing',
                );
              } else if (value == 'logout') {
                appState.logout();
                context.go('/login');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'profile', child: Text('Profile')),
              const PopupMenuItem(value: 'billing', child: Text('Billing')),
              const PopupMenuItem(value: 'logout', child: Text('Logout')),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CircleAvatar(
                backgroundImage: user?.profileImageUrl != null
                    ? NetworkImage(user!.profileImageUrl!)
                    : null,
                child: user?.profileImageUrl == null
                    ? const Icon(Icons.person)
                    : null,
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Center(
                child: Text(
                  'SkillSync',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: sidebarItems
                    .map(
                      (item) => ListTile(
                        leading: Icon(item.icon),
                        title: Text(item.title),
                        onTap: () {
                          Navigator.pop(context);
                          context.push(item.route);
                        },
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
      body: child,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AiChatDialog(),
          );
        },
        child: const Icon(Icons.psychology),
      ),
    );
  }
}
