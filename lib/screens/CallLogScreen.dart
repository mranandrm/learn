import 'package:flutter/material.dart';
import 'package:call_log/call_log.dart';

class CallLogScreen extends StatefulWidget {
  const CallLogScreen({Key? key}) : super(key: key);

  @override
  _CallLogScreenState createState() => _CallLogScreenState();
}

class _CallLogScreenState extends State<CallLogScreen> {
  Iterable<CallLogEntry> _entries = [];

  Future<void> _fetchCallLogs() async {
    try {
      final entries = await CallLog.get();
      setState(() {
        _entries = entries;
      });
    } catch (e) {
      debugPrint('Error fetching call log: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchCallLogs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call Log')),
      body: _entries.isEmpty
          ? const Center(child: Text('No call logs'))
          : ListView.builder(
        itemCount: _entries.length,
        itemBuilder: (context, index) {
          final entry = _entries.elementAt(index);
          return ListTile(
            title: Text(entry.name ?? entry.number ?? 'Unknown'),
            subtitle: Text(
              'Type: ${entry.callType}, '
                  'Date: ${DateTime.fromMillisecondsSinceEpoch(entry.timestamp ?? 0)}, '
                  'Duration: ${entry.duration}',
            ),
          );
        },
      ),
    );
  }
}
