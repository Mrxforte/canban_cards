import 'package:go_router/go_router.dart';
import '../presentation/pages/kanban_page.dart';
import '../presentation/pages/kpi_dashboard_page.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const KanbanPage()),
      GoRoute(
        path: '/kpi',
        builder: (context, state) => const KpiDashboardPage(),
      ),
    ],
  );
}
