import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upload_rapid/Features/auth/widget/DoconnectPorpup.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';

class CardButtons extends StatelessWidget {
  const CardButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    bool isLoading = authProvider.isLoading;

    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              child: Image.asset(
                'assets/images/icons_1.png',
                width: 50,
                height: 50,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: isLoading == false
                    ? () {
                        authProvider.loginWithGoogle();
                      }
                    : null,
                label: isLoading
                    ? CircularProgressIndicator()
                    : Text(Langservices.traduir('google_login')),
                icon: isLoading ? null : const Icon(FontAwesomeIcons.google),
                style: ElevatedButton.styleFrom(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
