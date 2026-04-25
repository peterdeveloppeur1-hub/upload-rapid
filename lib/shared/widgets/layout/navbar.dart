import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upload_rapid/shared/widgets/buttons/DeconnectButton.dart';
import 'package:upload_rapid/shared/widgets/common/Logo.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/shared/widgets/buttons/buildbutton.dart';
import 'package:upload_rapid/shared/widgets/layout/floatingMenu.dart';
import 'package:upload_rapid/shared/widgets/buttons/GradientButton.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/shared/widgets/common/language_combobox.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/Auth_Provider.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State createState() {
    return _NavBarState();
  }
}

class _NavBarState extends State<NavBar> {
  int currentIndex = 0;
  bool isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();
    final authProvider = context.watch<AuthProvider>();
    bool isLoggedIn = authProvider.isLoggedIn;

    double width = MediaQuery.of(context).size.width;

    if (width < 900) {
      return NavBar_mobil(isLoggedIn);
    } else {
      return NavBar_deskop();
    }
  }

  Widget NavBar_deskop() {
    return Container(
      height: 70,
      width: double.infinity, // Asire l pran tout lajè ekran an
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.1,
            ), // Yon lonbraj trè lejè (5% nwa)
            blurRadius: 30, // Pou lonbraj la dou
            spreadRadius: 2, // Pou l gaye yon ti kras
            offset: const Offset(0, 2), // Pouse lonbraj la yon ti kras anba
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Pati Logo
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300), // Bay yon limit
            child: Logo(),
          ),

          // Pati Bouton yo
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Buildbutton(
                tit: Langservices.traduir('home'),
                index: 0,
                icon: Icons.home,
                color: Colors.grey,
              ),
              const SizedBox(width: 20),
              DeconnectButton(),
              const SizedBox(width: 20),
              GradientButtton(tit: Langservices.traduir('start')),

              const SizedBox(width: 20),
              // LanguageComboBox
              SizedBox(width: 120, child: LanguageComboBox()),
            ],
          ),
        ],
      ),
    );
  }

  Widget NavBar_mobil(bool isLoggedIn) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      // Netwaye decoration si w pa bezwen l nan tout Column nan
      child: Column(
        mainAxisSize: MainAxisSize.min, // Evite Column nan pran tout ekran an
        children: [
          Container(
            height: 70,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.2),
              ),
            ),
            child: Row(
              children: [
                // 1. Bay Logo a tout espas ki rete a
                Expanded(child: Logo()),

                // 2. Pati dwat la ap pran sèlman sa l bezwen
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(isMenuOpen ? Icons.close : Icons.menu),
                      onPressed: () {
                        setState(() {
                          isMenuOpen = !isMenuOpen;
                        });
                      },
                    ),
                    // Retire Padding 50 a si l ap pouse LanguageComboBox deyò ekran an
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(width: 100, child: LanguageComboBox()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          menuFloating(
            isMenuOpen: isMenuOpen,
            onAction: (value) {
              setState(() {
                isMenuOpen = false;
              });

              // 2. Navige nan paj la tout pandan w ap kenbe lang lan
              if (value == 0) {
                context.go('/');
              } else if (value == 2) {
                context.go('/upload-guard');
              }
            },
          ),
        ],
      ),
    );
  }
}
