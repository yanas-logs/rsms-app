import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/work_orders/presentation/screens/create_work_order_screen.dart';
import '../../features/work_orders/presentation/screens/work_orders_screen.dart';
import '../../features/work_orders/presentation/screens/work_order_detail_screen.dart';

// Application routing configuration using [GoRouter].
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/work-orders',
            builder: (context, state) => const WorkOrdersScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/work-orders/create',
        builder: (context, state) => const CreateWorkOrderScreen(),
      ),
      GoRoute(
        path: '/work-orders/:id',
        builder: (context, state) => WorkOrderDetailScreen(
          workOrderId: state.pathParameters['id']!,
        ),
      ),
    ],
  );
}

/// Primary navigation shell wrapping top-level destinations.
class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final selectedIndex = location.startsWith('/work-orders') ? 1 : 0;

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          if (index == 0) context.go('/dashboard');
          if (index == 1) context.go('/work-orders');
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.build_outlined),
            selectedIcon: Icon(Icons.build),
            label: 'Work Orders',
          ),
        ],
      ),
    );
  }
}
