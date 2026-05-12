import 'dart:async';
import 'package:flutter/material.dart';
import '../core/routes/app_routes.dart';
import '../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int progress = 0;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startLoading();
  }

  void startLoading() {
    const totalTime = 5; // seconds
    const interval = 150; // milliseconds

    int totalTicks = (totalTime * 1000) ~/ interval;
    int currentTick = 0;

    timer = Timer.periodic(Duration(milliseconds: interval), (timer) {
      currentTick++;

      setState(() {
        progress = ((currentTick / totalTicks) * 100).toInt();
      });

      if (currentTick >= totalTicks) {
        timer.cancel();
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          /// 🔼 TOP SPACE
          Spacer(),

          /// 🔷 LOGO (CENTER)
          Center(child: Image.asset('assets/logo.png', height: 300)),

          /// 🔽 PUSH EVERYTHING ELSE TO BOTTOM
          Spacer(),

          /// 🔷 LOADING TEXT + BAR (BOTTOM)
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Column(
              children: [
                Text("Loading... $progress%", style: TextStyle(fontSize: 18)),

                SizedBox(height: 10),

                Container(
                  width: 180,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress / 100,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
