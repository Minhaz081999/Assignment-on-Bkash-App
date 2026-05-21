import 'package:flutter/material.dart';

class ProfileItemModel {
  final IconData icon;
  final String title;
  final String section; // এটি কোন সেকশনের (যেমন: Features, Preferences, Account)

  ProfileItemModel({
    required this.icon,
    required this.title,
    required this.section,
  });

  // প্রোফাইলের সব ডাটার কম্বাইন্ড লিস্ট
  static List<ProfileItemModel> profileList = [
    // সেকশন ১: Set Your Transaction Features
    ProfileItemModel(icon: Icons.fingerprint, title: 'One-Tap Transaction', section: 'Features'),
    ProfileItemModel(icon: Icons.nfc, title: 'bKash NFC', section: 'Features'),
    ProfileItemModel(icon: Icons.credit_card, title: 'Saved cards', section: 'Features'),
    ProfileItemModel(icon: Icons.link, title: 'Linked Apps', section: 'Features'),
    ProfileItemModel(icon: Icons.face_retouching_natural, title: 'Touch/Face ID', section: 'Features'),

    // সেকশন ২: Select Your Preferences
    ProfileItemModel(icon: Icons.palette_outlined, title: 'Select Theme', section: 'Preferences'),
    ProfileItemModel(icon: Icons.notifications_none, title: 'Notification Management', section: 'Preferences'),

    // সেকশন ৩: Manage Your Account
    ProfileItemModel(icon: Icons.person_outline, title: 'Update bKash Number', section: 'Account'),
    ProfileItemModel(icon: Icons.help_outline, title: 'Others', section: 'Account'),
  ];
}