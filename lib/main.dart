import 'package:flutter/material.dart';
import 'dart:html' as html; // Enpòte sa a enpòtan
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';
import 'package:upload_rapid/routes/Routes.dart';
import 'package:upload_rapid/Features/upload/provider/Seo_Provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qawtizzaomiskydhlaqx.supabase.co',
    anonKey: 'sb_publishable_b6XDXv4LZ_9vxwgzQr1Trg_k765jp95',
  );

  final langprovider = LangProvider();
  await langprovider.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: langprovider),
        ChangeNotifierProvider(create: (_) => UploadProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SeoProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRoute.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
