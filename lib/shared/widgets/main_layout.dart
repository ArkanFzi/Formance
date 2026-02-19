import 'package:flutter/material.dart';
import 'app_sidebar.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar (needs GoRouterState access)
          Builder(builder: (ctx) => const AppSidebar()),
          // Main content
          Expanded(child: child),
        ],
      ),
    );
  }
}
