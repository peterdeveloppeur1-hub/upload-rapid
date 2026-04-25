import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices {
  final supabase = Supabase.instance.client;

  // 🌐 GOOGLE LOGIN + YOUTUBE
  // 🌐 GOOGLE LOGIN + YOUTUBE
  Future<void> GOOGLE_LOGIN() async {
    await supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'http://localhost:3000', // METE YO SOU YON SÈL LIY KONSA:
      scopes: 'email profile https://www.googleapis.com/auth/youtube.upload',
      queryParams: {
        'prompt': 'consent',
        'access_type':
            'offline', // Sa enpòtan pou YouTube ka ba ou yon Refresh Token
      },
    );
  }

  // 🚪 LOGOUT
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  User? get currentUser => supabase.auth.currentUser;
}
