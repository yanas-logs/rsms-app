import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/work_orders/data/datasources/work_order_seed_datasource.dart';
import 'features/work_orders/data/repositories/in_memory_work_order_repository.dart';
import 'features/work_orders/presentation/providers/work_order_provider.dart';

void main() {
  final workOrderRepository = InMemoryWorkOrderRepository(
    kDebugMode ? buildInitialWorkOrderSeeds() : const [],
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WorkOrderProvider(repository: workOrderRepository),
        ),
      ],
      child: const RsmsApp(),
    ),
  );
}

// Root widget of the Repair Shop Management System application.
class RsmsApp extends StatelessWidget {
  const RsmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RSMS - Application',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
