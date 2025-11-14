import 'package:flutter/material.dart';
import '../constant.dart';
import '../widgets/app_bar_custom.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openMap() {
    Navigator.pushNamed(context, '/map');
  }

  void _sendSOS() {
    // For UI demo: show snackbar (actual SOS will be implemented with backend)
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('SOS sent (demo).')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Dashboard'),
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(Icons.person_pin, color: primaryColor, size: 36),
                title: Text('You (demo user)'),
                subtitle: Text('Last seen: —'),
                trailing: ElevatedButton(onPressed: _openMap, child: Text('Open Map')),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Center(
                child: ElevatedButton(
                  onPressed: _sendSOS,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(horizontal: 48, vertical: 24),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(90)),
                    elevation: 6,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.report_problem, size: 36, color: Colors.white),
                      SizedBox(height: 8),
                      Text('SOS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Press to send emergency', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                OutlinedButton.icon(onPressed: () {}, icon: Icon(Icons.settings), label: Text('Settings')),
                OutlinedButton.icon(onPressed: () {
                  // logout demo: back to login
                  Navigator.pushReplacementNamed(context, '/login');
                }, icon: Icon(Icons.logout), label: Text('Logout')),
              ],
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
