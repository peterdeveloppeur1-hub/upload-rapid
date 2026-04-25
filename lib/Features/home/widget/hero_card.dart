import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';

class HeroRightCard extends StatefulWidget {
  @override
  State<HeroRightCard> createState() => _HeroRightCardState();
}

class _HeroRightCardState extends State<HeroRightCard>
    with TickerProviderStateMixin {
  late AnimationController progressController;
  late AnimationController floatController;
  late AnimationController moveController;

  late Animation<double> progressAnim;
  late Animation<double> floatAnim;
  late Animation<double> moveAnim;

  @override
  void initState() {
    super.initState();

    // 🔥 PROGRESS (0 → 70% → loop)
    progressController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    )..repeat();

    progressAnim = Tween(begin: 0.0, end: 0.71).animate(
      CurvedAnimation(parent: progressController, curve: Curves.easeInOut),
    );

    // 🔥 MONTE / DESANN (upload + youtube)
    floatController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);

    floatAnim = Tween(begin: -12.0, end: 10.0).animate(
      CurvedAnimation(parent: floatController, curve: Curves.easeInOut),
    );

    // 🔥 GOCH ↔ DWAT (bolt)
    moveController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);

    moveAnim = Tween(
      begin: -30.0,
      end: 120.0,
    ).animate(CurvedAnimation(parent: moveController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    progressController.dispose();
    floatController.dispose();
    moveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 40,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 🔥 BACKGROUND ICON (ble pal)
          Icon(
            Icons.cloud_done_outlined,
            size: 120,
            color: Colors.blue.withOpacity(0.05),
          ),

          // 🔥 ICONS ANIMATIONS
          AnimatedBuilder(
            animation: Listenable.merge([floatAnim, moveAnim]),
            builder: (context, child) {
              return Stack(
                children: [
                  // Upload (monte/desann)
                  Positioned(
                    left: 40,
                    top: 80 + floatAnim.value,
                    child: _iconBox(
                      icon: Icons.upload,
                      bg: Color(0xFFE0ECFF),
                      color: Colors.blue,
                    ),
                  ),

                  // Bolt (goch ↔ dwat)
                  Positioned(
                    top: 100,
                    left: 140 + moveAnim.value,
                    child: _iconBox(
                      icon: Icons.flash_on,
                      bg: Color(0xFFFFF4E5),
                      color: Colors.orange,
                    ),
                  ),

                  // YouTube (monte/desann)
                  Positioned(
                    right: 40,
                    top: 80 - floatAnim.value,
                    child: _iconBox(
                      icon: Icons.play_arrow,
                      bg: Color(0xFFFFE5E5),
                      color: Colors.red,
                    ),
                  ),
                ],
              );
            },
          ),

          // 🔥 PROGRESS BOX
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: AnimatedBuilder(
                animation: progressAnim,
                builder: (context, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Langservices.traduir('compression_in_progress'),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      LinearProgressIndicator(
                        minHeight: 8,
                        value: progressAnim.value,
                        backgroundColor: Color(0xFFE5E7EB),
                        valueColor: AlwaysStoppedAnimation(Color(0xFF6366F1)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "${(progressAnim.value * 100).toInt()}%",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 TI BOX ICON
  Widget _iconBox({
    required IconData icon,
    required Color bg,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: color),
    );
  }
}
