import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/Features/auth/widget/DoconnectPorpup.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';

class DeconnectButton extends StatefulWidget {
  const DeconnectButton({super.key});

  @override
  State createState() {
    return _DeconnectButtonState();
  }
}

class _DeconnectButtonState extends State<DeconnectButton> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    bool isLoggedIn = authProvider.isLoggedIn;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          isLoggedIn
              ? showDialog(context: context, builder: (_) => DeconnectPorpup())
              : context.go('/auth/Login');
        },
        child: Row(
          children: [
            Icon(
              isLoggedIn ? Icons.login : Icons.account_circle,
              color: isLoggedIn ? Colors.red : Colors.grey,
            ),
            const SizedBox(width: 5),
            Text(
              isLoggedIn
                  ? Langservices.traduir('disconnected')
                  : Langservices.traduir('login'),
              style: TextStyle(
                color: isLoggedIn ? Colors.red : Colors.grey,
                backgroundColor: Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
