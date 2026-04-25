import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/core/language/app_language.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';

class LanguageComboBox extends StatefulWidget {
  @override
  State<LanguageComboBox> createState() => _LanguageComboBoxState();
}

class _LanguageComboBoxState extends State<LanguageComboBox> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  void toggleDropdown() {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlay();
      Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
    } else {
      closeDropdown();
    }
  }

  void closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _createOverlay() {
    final langProvider = context.read<LangProvider>();

    return OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  onTap: closeDropdown,
                  child: Container(color: Colors.transparent),
                ),
              ),

              CompositedTransformFollower(
                link: _layerLink,
                offset: Offset(-120, 50),
                child: Material(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 220,
                    height: 220,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      itemCount: appLanguages.length,
                      itemBuilder: (context, index) {
                        final lang = appLanguages[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                          ), // 🔥 distans la
                          child: InkWell(
                            onTap: () {
                              closeDropdown();
                              langProvider.changeLang(lang.code);
                            },
                            child: Row(
                              children: [
                                Image.network(
                                  lang.flagUrl,
                                  width: 24,
                                  height: 16,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(lang.name)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LangProvider>();

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: toggleDropdown,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text("🌍 ${provider.currentLang.toUpperCase()}"),
        ),
      ),
    );
  }
}
