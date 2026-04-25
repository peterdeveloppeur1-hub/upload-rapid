import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';
import 'dart:ui'; //
import 'package:upload_rapid/shared/widgets/buttons/DeconnectButton.dart';

class menuFloating extends StatefulWidget {
  final bool isMenuOpen;
  final Function(int) onAction;

  const menuFloating({
    super.key,
    required this.isMenuOpen,
    required this.onAction,
  });

  @override
  State createState() {
    return _menuFloatingState();
  }
}

class _menuFloatingState extends State<menuFloating> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    bool isLoggedIn = authProvider.isLoggedIn;

    return Center(
      child: AnimatedSize(
        duration: Duration(milliseconds: 600),
        curve: Curves.elasticOut,
        child: widget.isMenuOpen
            ? Container(
                // Nou fikse lajè a selon ekran an (max 600)
                width: double.infinity,

                height: 200, // Wotè fiks lè l ouvè
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9), // Blan klè transparan
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.9)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.home),
                            title: Text(Langservices.traduir('home')),
                            onTap: () {
                              widget.onAction(0);
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 13, bottom: 15),
                            child: DeconnectButton(),
                          ),

                          ElevatedButton(
                            onPressed: () => widget.onAction(2),
                            style: ElevatedButton.styleFrom(
                              padding:
                                  EdgeInsets.zero, // Retire padding default la
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  20,
                                ), // Menm radius ak Container a
                              ),
                            ),
                            child: Ink(
                              decoration: BoxDecoration(
                                // Mete koulè gradient ou vle yo la
                                gradient: const LinearGradient(
                                  colors: [Colors.blue, Colors.purple],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Container(
                                height: 50, // Wotè bouton an
                                alignment: Alignment.center,
                                child: Text(
                                  Langservices.traduir('start'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox(
                width: 350,
                height: 0,
              ), // Lè l fèmen, nou ba l yon bwat vid
      ),
    );
  }
}
