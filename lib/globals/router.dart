import 'package:go_router/go_router.dart';
import 'package:skillsync/globals/app_state.dart';
import 'package:skillsync/user_role.dart';
import 'package:skillsync/pages/login_page.dart';
import 'package:skillsync/pages/register_page.dart';
import 'package:skillsync/pages/student_dashboard_page.dart';
import 'package:skillsync/pages/student_earnings_page.dart';
import 'package:skillsync/pages/student_market_page.dart';
import 'package:skillsync/pages/student_workspace_page.dart';
import 'package:skillsync/pages/student_profile_page.dart';
import 'package:skillsync/pages/student_billing_page.dart';
import 'package:skillsync/pages/s_m_e_dashboard_page.dart';
import 'package:skillsync/pages/s_m_e_automations_page.dart';
import 'package:skillsync/pages/s_m_e_jobs_page.dart';
import 'package:skillsync/pages/s_m_e_pipeline_page.dart';
import 'package:skillsync/pages/s_m_e_profile_page.dart';
import 'package:skillsync/pages/s_m_e_billing_page.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  refreshListenable: AppState(),
  redirect: (context, state) {
    final appState = AppState.of(context, listen: false);
    final bool loggedIn = appState.isAuthenticated;
    final bool loggingIn =
        state.matchedLocation == '/login' ||
        state.matchedLocation == '/register';
    if (!loggedIn) {
      return loggingIn ? null : '/login';
    }
    if (loggingIn) {
      return appState.currentUser?.role == UserRole.student
          ? '/student/dashboard'
          : '/sme/dashboard';
    }
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/student/dashboard',
      builder: (context, state) => const StudentDashboardPage(),
    ),
    GoRoute(
      path: '/student/earnings',
      builder: (context, state) => const StudentEarningsPage(),
    ),
    GoRoute(
      path: '/student/market',
      builder: (context, state) => const StudentMarketPage(),
    ),
    GoRoute(
      path: '/student/workspace',
      builder: (context, state) => const StudentWorkspacePage(),
    ),
    GoRoute(
      path: '/student/profile',
      builder: (context, state) => const StudentProfilePage(),
    ),
    GoRoute(
      path: '/student/billing',
      builder: (context, state) => const StudentBillingPage(),
    ),
    GoRoute(
      path: '/sme/dashboard',
      builder: (context, state) => const SMEDashboardPage(),
    ),
    GoRoute(
      path: '/sme/automations',
      builder: (context, state) => const SMEAutomationsPage(),
    ),
    GoRoute(
      path: '/sme/jobs',
      builder: (context, state) => const SMEJobsPage(),
    ),
    GoRoute(
      path: '/sme/pipeline',
      builder: (context, state) => const SMEPipelinePage(),
    ),
    GoRoute(
      path: '/sme/profile',
      builder: (context, state) => const SMEProfilePage(),
    ),
    GoRoute(
      path: '/sme/billing',
      builder: (context, state) => const SMEBillingPage(),
    ),
  ],
);
