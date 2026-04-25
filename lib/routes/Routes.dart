import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:upload_rapid/Features/UploadGuardPage/UploadGuardPage.dart';
import 'package:upload_rapid/Features/home/pages/home_page.dart';
import 'package:upload_rapid/Features/upload/pages/Upload_Page.dart';
import 'package:upload_rapid/shared/widgets/layout/navbar.dart';
import 'package:upload_rapid/Features/auth/pages/Login_Page.dart';

class AppRoute {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          // ✅ Nou itilize yon Scaffold senp kounye a depi w retire LoadingWrapper la
          return Scaffold(
            body: Stack(
              children: [
                Positioned.fill(child: child),
                const Positioned(top: 0, left: 0, right: 0, child: NavBar()),
              ],
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: MyHomePage()),
          ),
          GoRoute(
            path: '/auth/Login',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: MyLoginPage()),
          ),
          GoRoute(
            path: '/auth/Upload',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: MyUploadPage()),
          ),
          GoRoute(
            path: '/upload-guard',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: UploadGuardPage()),
          ),
        ],
      ),
    ],
  );
}
