import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:ledscreen/providers/app_providers.dart';

class LottieControlCard extends StatefulWidget {
  const LottieControlCard({super.key});

  @override
  State<LottieControlCard> createState() => _LottieControlCardState();
}

class _LottieControlCardState extends State<LottieControlCard>
    with SingleTickerProviderStateMixin {

  late AnimationController _lottieController;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(
      vsync: this,
      duration: const Duration(
          milliseconds: 1200
      ),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {

        // 🔁 SYNC LOTTIE WITH PROVIDER
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _lottieController.animateTo(
            appProvider.animationTarget,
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
            child: Transform.scale(
              scale: 1.2,
              child: Lottie.asset(
                'assets/day_night.json',
                controller: _lottieController,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}
