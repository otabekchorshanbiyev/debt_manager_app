import 'package:flutter_contacts/flutter_contacts.dart';

Future<List<Contact>> fetchContacts() async {
  final status = await FlutterContacts.permissions.request(PermissionType.readWrite);
  if (status == PermissionStatus.granted) {

    List<Contact> contacts = await FlutterContacts.getAll(
      properties: {
        ContactProperty.phone,
        ContactProperty.name,
        ContactProperty.email,
      },
    );

    // Get a specific contact with all properties
    Contact? contact = await FlutterContacts.get(
      contacts.first.id!,
      properties: ContactProperties.all,
    );
    return contacts;
  }
  else{
    throw Exception("Contact permissions not granted");
  }
}
