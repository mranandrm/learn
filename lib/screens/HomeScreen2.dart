import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';


class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> {

  String _status = 'Unknown';


  // Check permission status
  Future<void> _checkPermission() async {
    final status = await Permission.camera.status;
    setState(() {
      _status = status.toString();
    });
  }

  // Request permission
  Future<void> _requestPermission() async {
    final result = await Permission.camera.request();
    setState(() {
      _status = result.toString();
    });

    if (result.isGranted) {
      // Permission granted — you can access the camera
      print('Camera permission granted');
    }
    else if (result.isDenied) {
      // Permission denied (but not permanently)
      print('Camera permission denied');
    }
    else if (result.isPermanentlyDenied) {
      // Permission permanently denied — you need to direct user to app settings
      print('Camera permission permanently denied. Please open settings.');
      openAppSettings();
    }
  }

  Future<void> _requestMultiple() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.location,
      Permission.storage,
      Permission.camera,
    ].request();

    if (statuses[Permission.location]?.isGranted == true) {
      print('Location granted');
    }
    if (statuses[Permission.storage]?.isDenied == true) {
      print('Storage denied');
    }
    // etc.

    // Example of checking service status (for permissions where OS has “service” concept)
    final serviceStatus = await Permission.locationWhenInUse.serviceStatus;
    if (serviceStatus.isEnabled) {
      print('Location service enabled');
    } else {
      print('Location service disabled');
    }
  }


  @override
  void initState() {
    super.initState();
    // _checkPermission();
    // _requestPermission();
    _requestMultiple();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera Permission Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Permission status: $_status'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _requestPermission,
              child: Text('Request Camera Permission'),
            ),
          ],
        ),
      ),
    );
  }
}
