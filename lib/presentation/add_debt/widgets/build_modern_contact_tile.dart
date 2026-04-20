/*


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/models/contact/contact.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildModernContactTile(Contact contact, BuildContext context) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFF5F5F7), // Matches your input theme
      borderRadius: BorderRadius.circular(16),
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: Colors.black12,
        child: Text(
          contact.displayName?.substring(0, 1) ?? "?",
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(
        contact.displayName ?? "No Name",
        style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15),
      ),
      subtitle: Text(
        contact.phones.isNotEmpty ? contact.phones.first.number : "No Phone",
        style: GoogleFonts.inter(color: Colors.black54, fontSize: 13),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.black26),
      onTap: () {
        _nameController.text = contact.displayName ?? "";

        Navigator.pop(context);
      },
    ),
  );
}*/
