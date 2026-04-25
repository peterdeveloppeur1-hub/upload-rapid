import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/AuthServices.dart';

class AuthProvider extends ChangeNotifier {
  final AuthServices _authServices = AuthServices();

  bool isLoading = false;

  bool get isLoggedIn => _authServices.currentUser != null;

  // 🔐 LOGIN GOOGLE
  Future<void> loginWithGoogle() async {
    isLoading = true;
    notifyListeners();

    await _authServices.GOOGLE_LOGIN();

    isLoading = false;
    notifyListeners();
  }

  // 🚪 LOGOUT
  Future<void> logOut() async {
    isLoading = true;
    notifyListeners();

    await _authServices.signOut();

    isLoading = false;
    notifyListeners();
  }
}
