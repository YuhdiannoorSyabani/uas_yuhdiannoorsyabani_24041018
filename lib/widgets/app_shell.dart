import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  final List<Map<String, String>> menuItems = const [
    {'title': 'Home', 'path': '/'},
    {'title': 'About', 'path': '/about'},
    {'title': 'Services', 'path': '/services'},
    {'title': 'Contact', 'path': '/contact'},
  ];

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.path;

    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.hub_rounded,
              color: AppColors.champagneGold,
              size: 30,
            ),

            const SizedBox(width: 10),

            const Text(
              'NEXORA',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontSize: 21,
              ),
            ),
          ],
        ),

        actions: [
          if (!isMobile)
            ...menuItems.map((item) {
              final isActive = currentPath == item['path'];

              return TextButton(
                onPressed: () {
                  context.go(item['path']!);
                },

                child: Text(
                  item['title']!,
                  style: TextStyle(
                    color: isActive
                        ? AppColors.champagneGold
                        : AppColors.pureWhite,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }),

          if (isMobile)
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu),

              onSelected: (path) {
                context.go(path);
              },

              itemBuilder: (context) {
                return menuItems.map((item) {
                  return PopupMenuItem<String>(
                    value: item['path']!,
                    child: Text(item['title']!),
                  );
                }).toList();
              },
            ),

          const SizedBox(width: 20),
        ],
      ),

      body: Column(
        children: [
          Expanded(child: child),

          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),

      color: AppColors.deepBlue,

      child: const Column(
        children: [
          Text(
            'NEXORA TECHNOLOGY',
            style: TextStyle(
              color: AppColors.champagneGold,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),

          SizedBox(height: 12),

          Text(
            'Engineering Digital Excellence.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.pureWhite),
          ),

          SizedBox(height: 18),

          Divider(color: AppColors.slateGray),

          SizedBox(height: 12),

          Text(
            '© 2026 NEXORA Technology. All Rights Reserved.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.slateGray, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
