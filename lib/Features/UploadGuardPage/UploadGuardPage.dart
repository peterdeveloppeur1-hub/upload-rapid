import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';

class UploadGuardPage extends StatefulWidget {
  const UploadGuardPage({super.key});

  @override
  State<UploadGuardPage> createState() => _UploadGuardPageState();
}

class _UploadGuardPageState extends State<UploadGuardPage> {
  @override
  void initState() {
    super.initState();
    // Nou lanse verifikasyon an apre premye "frame" la fin desine
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkUser();
    });
  }

  Future<void> _checkUser() async {
    if (!mounted) return;

    final auth = context.read<AuthProvider>();

    // Si AuthProvider ou a gen yon metòd pou inisyalize sesyon an, rele l la
    // await auth.initialize();

    if (auth.isLoggedIn) {
      // ✅ Si l konekte → ale nan paj Upload
      if (mounted) context.go('/auth/Upload');
    } else {
      // ❌ Si l pa konekte → ale nan Login
      if (mounted) context.go('/auth/Login');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Nou ka koute AuthProvider isit la tou pou sekirite
    // Si isLoggedIn chanje pandan n sou paj sa a, li ka deklanche redireksyon an
    return const Scaffold(body: CircularProgressIndicator());
  }
}
