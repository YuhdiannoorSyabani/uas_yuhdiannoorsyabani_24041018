import 'package:go_router/go_router.dart';

import '../../pages/home/home_page.dart';
import '../../pages/about/about_page.dart';
import '../../pages/services/services_page.dart';
import '../../pages/contact/contact_page.dart';

import '../../widgets/app_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },

      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) =>
              const HomePage(),
        ),

        GoRoute(
          path: '/about',
          builder: (context, state) =>
              const AboutPage(),
        ),

        GoRoute(
          path: '/services',
          builder: (context, state) =>
              const ServicesPage(),
        ),

        GoRoute(
          path: '/contact',
          builder: (context, state) =>
              const ContactPage(),
        ),
      ],
    ),
  ],
);