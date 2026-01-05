import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:ledscreen/providers/app_providers.dart';
import 'package:ledscreen/color/color_theme.dart';

double lampScale(bool isOn) {
  return isOn ? 1.1 : 0.9;
}

class SwitchControllerCard extends StatefulWidget {
  const SwitchControllerCard({super.key});

  @override
  State<SwitchControllerCard> createState() => _SwitchControllerCardState();
}

class _SwitchControllerCardState extends State<SwitchControllerCard>
  with SingleTickerProviderStateMixin {

late AnimationController _bulbController;

  @override
  void initState() {
    super.initState();
    _bulbController = AnimationController(
        vsync: this,
        duration: const Duration(
          milliseconds: 500
        ),
    );
  }

  @override
  void dispose() {
    _bulbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        WidgetsBinding.instance.addPostFrameCallback((_){
          _bulbController.animateTo(
            appProvider.lampAnimationTarget,
            curve: Curves.easeInOut
          );
        });
        return Container(
          margin: const EdgeInsets.symmetric(
              horizontal: 15
          ),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: appProvider.animatedBackgroundReverse,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "LED Controller",
                    style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: appProvider.animatedBackground,
                        fontWeight: FontWeight.bold
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10
                ),
                child: Text(
                  "The LED system operates in two modes: an automatic mode based on an LDR sensor and a manual mode controlled directly by the user.",
                  style: GoogleFonts.poppins(
                      color: appProvider.animatedBackground,
                      fontSize: 12
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: appProvider.animatedBackground,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0,2),
                      )
                    ]
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Current Led Status",
                            style: GoogleFonts.poppins(
                              color: appProvider.animatedTextColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            appProvider.isLampOn ? "ON" : "OFF",
                            style: GoogleFonts.poppins(
                                fontSize: 70,
                                fontWeight: FontWeight.bold,
                                color: appProvider.isLampOn
                                    ? ColorTheme.yellow
                                    : ColorTheme.night
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Manual Mode",
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: appProvider.animatedTextColor
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Transform.scale(
                                scale: 0.85,
                                child: CupertinoSwitch(
                                  value: appProvider.isLampOn,
                                  activeTrackColor: ColorTheme.yellow,
                                  inactiveTrackColor: ColorTheme.night,
                                  onChanged: appProvider.isAutoMode
                                      ? null
                                      : (value) {
                                    appProvider.setLamp(value);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                        flex: 2,
                        child: Transform.scale(
                          scale: lampScale(appProvider.isLampOn),
                          child: Lottie.asset(
                              'assets/light_bulb.json',
                              controller: _bulbController,
                              fit: BoxFit.contain
                          ),
                        ))
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

