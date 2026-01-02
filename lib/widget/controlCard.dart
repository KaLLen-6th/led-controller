import 'package:flutter/material.dart';
import 'package:ledscreen/providers/app_providers.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class WeatherControlCard extends StatelessWidget {
  final AnimationController controller;

  const WeatherControlCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.animateTo(
            appProvider.animationTarget,
            duration: const Duration(
                milliseconds: 500),
            curve: Curves.easeInOut,
          );
        });
        return Container(
          height: 270,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: appProvider.animatedCardGradient,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Opacity(
              opacity: appProvider.isLampOn ? 1.0 : 1.0,
              child: Transform.scale(
                scale: 1.2,
                child: Lottie.asset(
                  'assets/day_night.json',
                  controller: controller,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
