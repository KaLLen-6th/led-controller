import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ledscreen/color/color_theme.dart';
import 'package:ledscreen/widget/controlSwitch.dart';
import 'package:provider/provider.dart';
import 'package:ledscreen/providers/app_providers.dart';
import 'package:ledscreen/widget/controlCard.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    // === SYNC LOTTIE WITH PROVIDER ===
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.animateTo(
        appProvider.animationTarget,
        duration: const Duration(
            milliseconds: 1200
        ),
        curve: Curves.easeInOut,
      );
    });
    return Scaffold(
      backgroundColor: appProvider.animatedBackground,
      appBar: AppBar(
        backgroundColor: appProvider.animatedBackground,
        title: Text(
          "DASHBOARD",
          style: GoogleFonts.poppins(
            fontSize: 23,
            fontWeight: FontWeight.w600,
            color: appProvider.animatedTextColor
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {

              },
              icon: Image.asset(
                'assets/logout.png',
                height: 25,
                color: appProvider.animatedTextColor,
              ),
          ),
        ],
      ),
      body: Column(
          children: [
            // ===== CONTENT =====
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  // === WEATHER / LOTTIE CARD ===
                  WeatherControlCard(
                    controller: _controller,
                  ),
                  // === SWITCH CONTROLLER CARD ===
                  const SwitchControllerCard(),
                  // const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
          margin: const EdgeInsets.all(10),
          backgroundColor: appProvider.animatedBackground,
          onTap: (index) {
            setState(() {
            _currentIndex = index;
          });
          },
          items: [
            SalomonBottomBarItem(
                icon: Icon(
                  Icons.dashboard,
                  color: appProvider.animatedTextColor,
                ),
                title: Text(
                    "Dashboard",
                style: GoogleFonts.poppins(
                  color: appProvider.animatedTextColor
                ),
                ),
              selectedColor: appProvider.animatedTextColor
            ),
            SalomonBottomBarItem(
                icon: Icon(
                  Icons.settings,
                  color: appProvider.animatedTextColor,
                ),
                title: Text(
                  "Settings",
                  style: GoogleFonts.poppins(
                      color: appProvider.animatedTextColor
                  ),
                ),
                selectedColor: appProvider.animatedTextColor
            ),
          ]
      ),
    );
  }
}
