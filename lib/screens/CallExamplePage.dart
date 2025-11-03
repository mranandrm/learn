import 'package:flutter/material.dart';
import 'package:another_telephony/telephony.dart';

class CallExamplePage extends StatefulWidget {
  const CallExamplePage({Key? key}) : super(key: key);

  @override
  State<CallExamplePage> createState() => _CallExamplePageState();
}

class _CallExamplePageState extends State<CallExamplePage> {
  final Telephony _telephony = Telephony.instance;
  bool _permissionsGranted = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final bool? granted = await _telephony.requestPhoneAndSmsPermissions;
    if (granted == true) {
      setState(() {
        _permissionsGranted = true;
      });
    } else {
      // handle permission denied
      setState(() {
        _permissionsGranted = false;
      });
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    if (!_permissionsGranted) {
      await _checkPermissions();
      if (!_permissionsGranted) return;
    }

    // Use the openDialer or call directly
    await _telephony.openDialer(phoneNumber);
    // Or if you want to start the call directly (if supported):
    // await _telephony.callNumber(phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _makePhoneCall("1234567890"),
          child: const Text("Call 123-456-7890"),
        ),
      ),
    );
  }
}
