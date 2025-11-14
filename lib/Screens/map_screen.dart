import 'package:flutter/material.dart';
import '../widgets/app_bar_custom.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Map'),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.map, size: 86, color: Colors.blueGrey),
            SizedBox(height: 12),
            Text('Map placeholder', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Google Map will be added in Step 2', style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
