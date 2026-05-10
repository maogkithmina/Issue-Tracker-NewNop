import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/issue_provider.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/issue_list_screen.dart';
import 'screens/issue_detail_screen.dart';
import 'screens/issue_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => IssueProvider())],
      child: MaterialApp(
        title: 'Issue Tracker',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/dashboard': (context) => const DashboardScreen(),
          '/issue-list': (context) => const IssueListScreen(),
          '/issue-detail': (context) => const IssueDetailScreen(),
          '/issue-form': (context) => const IssueFormScreen(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
