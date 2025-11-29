import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'routes/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://zhdtocpvgtzvwvwvwwsr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpoZHRvY3B2Z3R6dnd2d3Z3d3NyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM1NTQ5ODcsImV4cCI6MjA3OTEzMDk4N30.QRP2sQHlBdvpnLrbmvZ_GTYvmaqP2oFhWk5Tx7UmuiQ',
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      // backButtonDispatcher: RootBackButtonDispatcher(),
    );
  }
}
