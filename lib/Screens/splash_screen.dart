import 'package:flutter/material.dart';
import '../constant.dart';
import '../widgets/app_bar_custom.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 6), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Tracking App'),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.gps_fixed, size: 84, color: primaryColor),
            SizedBox(height: 12),
            Text('Tracker', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Simple Mobile Tracking App UI', style: TextStyle(color: Colors.grey[700])),
          ],
        ),
      ),
    );
  }
}
