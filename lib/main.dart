import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'data/app_repository.dart';
import 'data/mock_repository.dart';
import 'providers/application_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/internship_provider.dart';
import 'providers/notification_provider.dart';
import 'screens/app_root.dart';

void main() {
  runApp(const OjtConnectApp());
}

class OjtConnectApp extends StatelessWidget {
  const OjtConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Swap MockRepository for a FirebaseRepository here when Firebase is added.
        Provider<AppRepository>(create: (_) => MockRepository()),
        ChangeNotifierProvider<AuthProvider>(
          create: (c) => AuthProvider(c.read<AppRepository>()),
        ),
        ChangeNotifierProvider<InternshipProvider>(
          create: (c) => InternshipProvider(c.read<AppRepository>()),
        ),
        ChangeNotifierProvider<ApplicationProvider>(
          create: (c) => ApplicationProvider(c.read<AppRepository>()),
        ),
        ChangeNotifierProvider<NotificationProvider>(
          create: (c) => NotificationProvider(c.read<AppRepository>()),
        ),
      ],
      child: MaterialApp(
        title: 'OJTConnect',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const AppRoot(),
      ),
    );
  }
}
