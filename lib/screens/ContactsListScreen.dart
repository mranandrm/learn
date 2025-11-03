import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class ContactsListScreen extends StatefulWidget {
  const ContactsListScreen({Key? key}) : super(key: key);

  @override
  _ContactsListScreenState createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends State<ContactsListScreen> {
  List<Contact>? _contacts;
  bool _permissionDenied = false;

  @override
  void initState() {
    super.initState();
    _fetchContacts();
  }

  Future<void> _fetchContacts() async {
    // Request READ permission (readonly: true means we won’t ask for write)
    if (!await FlutterContacts.requestPermission(readonly: true)) {
      setState(() {
        _permissionDenied = true;
      });
      return;
    }

    // Fetch contacts (just minimal info)
    List<Contact> contacts = await FlutterContacts.getContacts();
    setState(() {
      _contacts = contacts;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_permissionDenied) {
      return Scaffold(
        appBar: AppBar(title: const Text('Contacts')),
        body: const Center(child: Text('Permission denied')),
      );
    }
    if (_contacts == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Contacts')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: ListView.builder(
        itemCount: _contacts!.length,
        itemBuilder: (context, index) {
          final c = _contacts![index];
          return ListTile(
            title: Text(c.displayName),
            onTap: () async {
              // Fetch full contact (with properties) when tapped
              final full = await FlutterContacts.getContact(c.id);
              if (full == null) return;
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ContactDetailsScreen(contact: full),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ContactDetailsScreen extends StatelessWidget {
  final Contact contact;
  const ContactDetailsScreen({Key? key, required this.contact}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact.displayName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('First name: ${contact.name.first}'),
            Text('Last name: ${contact.name.last}'),
            Text('Phones: ${contact.phones.map((p) => p.number).join(', ')}'),
            Text('Emails: ${contact.emails.map((e) => e.address).join(', ')}'),
            // you can go on to show addresses, organizations etc.
          ],
        ),
      ),
    );
  }
}
