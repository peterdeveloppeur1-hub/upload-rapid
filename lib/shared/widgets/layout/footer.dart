import 'package:flutter/material.dart';
import 'package:upload_rapid/shared/widgets/common/Logo.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/shared/widgets/buttons/footer_button.dart';
import 'package:upload_rapid/shared/widgets/buttons/Button_Rezososyal.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';

// ... lòt imports ou yo ...

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      color: const Color(0xFF263238), // BlueGrey[900]
      child: Column(
        children: [
          // Seksyon kontni
          isMobile
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: _buildSections(context, isMobile),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildSections(context, isMobile),
                ),

          const SizedBox(height: 40),
          const Divider(color: Colors.grey, thickness: 0.3),
          const SizedBox(height: 20),

          // Copyright & Sosyal
          _BottomBar(isMobile: isMobile),
        ],
      ),
    );
  }

  List<Widget> _buildSections(BuildContext context, bool isMobile) {
    final spacer = isMobile
        ? const SizedBox(height: 40)
        : const SizedBox.shrink();

    return [
      _BrandBlock(isMobile: isMobile),
      spacer,
      _LinkBlock(title: 'product', links: ['documentation'], startIdx: 0),
      spacer,
      _LinkBlock(
        title: 'support',
        links: ['help_center', 'Contact', 'Statut'],
        startIdx: 1,
      ),
      spacer,
      _LinkBlock(
        title: 'legal',
        links: ['legal_notice', 'privacy_policy', 'terms_of_use'],
        startIdx: 4,
      ),
    ];
  }
}

// --- WIDGET POU BLÒK LYEN YO ---
class _LinkBlock extends StatelessWidget {
  final String title;
  final List<String> links;
  final int startIdx;

  const _LinkBlock({
    required this.title,
    required this.links,
    required this.startIdx,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          Langservices.traduir(title),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        ...links.asMap().entries.map((entry) {
          return FooterButton(
            // Sèvi ak yon widget separe pou jere hover
            tit: Langservices.traduir(entry.value),
            index: startIdx + entry.key,
          );
        }).toList(),
      ],
    );
  }
}

// --- WIDGET POU BRANDING (LOGO) ---
class _BrandBlock extends StatelessWidget {
  final bool isMobile;
  const _BrandBlock({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: const Logo(),
        ),
        const SizedBox(height: 10),
        Text(
          Langservices.traduir('quick_solution'),
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

// --- WIDGET POU COPYRIGHT & SOSYAL ---
class _BottomBar extends StatelessWidget {
  final bool isMobile;
  const _BottomBar({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: isMobile ? Axis.vertical : Axis.horizontal,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          Langservices.traduir('copyright_text'),
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
        if (isMobile) const SizedBox(height: 20),
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ButtonSosyal(icon: FontAwesomeIcons.youtube, index: 0),
            SizedBox(width: 30),
            ButtonSosyal(icon: FontAwesomeIcons.tiktok, index: 1),
          ],
        ),
      ],
    );
  }
}
