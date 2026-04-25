import 'package:flutter/material.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:provider/provider.dart';

/// ---------------- CARD ----------------
class FeatureCard extends StatefulWidget {
  final String title;
  final String subTitle;
  final String? image;
  final IconData icon;
  final Color iconBg1;
  final Color iconBg2;

  const FeatureCard({
    super.key,
    required this.iconBg1,
    required this.iconBg2,
    required this.title,
    required this.subTitle,
    required this.image,
    required this.icon,
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool isHover = false;

  /// 🔥 FONKSYON ZOOM (ou ka rele li nenpòt kote nan class la)
  Widget zoomOnHover({required Widget child}) {
    return AnimatedScale(
      scale: isHover ? 1.1 : 1.0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: SelectionArea(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white, // 🔥 background kad
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey, width: 0.3),
            boxShadow: isHover ? [BoxShadow(blurRadius: 10)] : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),

              /// 🔵 ICON
              zoomOnHover(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [widget.iconBg1, widget.iconBg2],
                    ),
                  ),
                  child: Icon(widget.icon, color: Colors.white, size: 35),
                ),
              ),

              const SizedBox(height: 10),

              /// 📝 TITLE
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              /// 📄 SUBTITLE
              Text(
                widget.subTitle,
                style: TextStyle(color: Colors.grey[400], fontSize: 20),
              ),

              const SizedBox(height: 10),

              /// 🖼 IMAGE
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: zoomOnHover(
                    child: widget.image != null
                        ? Image.network(
                            widget.image!,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            // Sa a anpeche ekran an rete vid pandan foto a ap chaje
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator.adaptive(),
                              );
                            },
                            // Si URL la pa bon oswa entènèt la koupe
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: Colors.grey[200],
                                  child: const Icon(
                                    Icons.broken_image,
                                    color: Colors.grey,
                                  ),
                                ),
                          )
                        : const Center(
                            child: CircularProgressIndicator.adaptive(),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
