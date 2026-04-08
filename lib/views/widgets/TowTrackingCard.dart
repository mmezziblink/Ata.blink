import 'package:blink_solution/controllers/folder_controller.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/views/widgets/AnimatedDottedRoad.dart';
import 'package:blink_solution/views/widgets/DottedRoadPainter.dart';
import 'package:blink_solution/views/widgets/MapBackgroudPainter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

class TowTrackingCard extends StatelessWidget {
  final AnimationController controller;
  final RxDouble distance;
  final RxBool tracking;
  const TowTrackingCard({
    super.key,
    required this.controller,
    required this.distance,
    required this.tracking,
  });
  Path buildRoadPath(Size size) {
    return Path()
      ..moveTo(size.width * 0.25, size.height * 0.7)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.5,
        size.width * 0.75,
        size.height * 0.35,
      );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final path = buildRoadPath(size);
          final metric = path.computeMetrics().first;

          return Stack(
            children: [
              // 🗺️ Fond carte (lignes)
              Positioned.fill(
                child: Image.asset(
                  'assets/images/blue-city.jpg',
                  fit: BoxFit.cover,
                ),
              ),

              // 📏 Distance
              Positioned(
                top: 16,
                left: 16,
                child: Obx(() {
                  if (tracking.value) {
                    return CircularProgressIndicator(color: primaryColor);
                  }
                  return Text(
                    "${distance.value} km",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  );
                }),
              ),

              // 🛣️ Route pointillée
              Positioned.fill(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: AnimatedBuilder(
                    animation: controller,
                    builder: (_, __) {
                      return CustomPaint(
                        painter: AnimatedDottedRoadPainter(
                          controller.value * 30,
                        ),
                      );
                    },
                  ),
                ),
              ),
              // 🚚 Dépanneuse
              Positioned(
                left: 60,
                top: 120,
                child: Icon(
                  Symbols.auto_towing, // Dépanneuse
                  size: 40,
                  color: Colors.blue,
                ),
              ),
              // 🚗 VOITURE ACCIDENTÉE (fixe)
              Positioned(
                right: size.width * 0.15 - 5,
                top: size.height * 0.35 - 20,
                child: const Icon(Icons.car_crash, color: Colors.red, size: 40),
              ),
            ],
          );
        },
      ),
    );
  }
}
