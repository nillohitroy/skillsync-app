import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/globals/app_state.dart';
import 'package:skillsync/pages/dashboard_layout.dart';
import 'package:skillsync/nav_constants.dart';

@NowaGenerated()
class StudentMarketPage extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const StudentMarketPage({super.key});

  @override
  State<StudentMarketPage> createState() {
    return _StudentMarketPageState();
  }
}

@NowaGenerated()
class _StudentMarketPageState extends State<StudentMarketPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppState.of(context, listen: false).fetchJobsAsync();
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.of(context);
    final jobs = appState.jobs;
    return DashboardLayout(
      title: 'Market',
      sidebarItems: NavConstants.studentSidebarItems,
      child: appState.isLoading && jobs.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => appState.fetchJobsAsync(),
              child: GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                ),
                itemCount: jobs.isEmpty ? 6 : jobs.length,
                itemBuilder: (context, i) {
                  if (jobs.isEmpty) {
                    return _buildPlaceholderCard(context, i);
                  }
                  final job = jobs[i];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=400',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                job.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                job.salary,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                job.location,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: () {},
                                  child: const Text('Apply Now'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }

  Widget _buildPlaceholderCard(BuildContext context, int i) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image, color: Colors.white, size: 48),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Loading Gig...',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text('\$ --', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                const SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: null,
                    child: Text('Apply Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
