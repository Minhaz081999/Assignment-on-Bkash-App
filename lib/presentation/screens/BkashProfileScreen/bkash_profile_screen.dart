import 'package:flutter/material.dart';
import 'package:bkash_dummy_app/core/app_colors.dart';
import 'package:bkash_dummy_app/data/model/profile_item_model.dart';

import '../../../core/app_paths.dart'; // আপনার তৈরি করা প্রোফাইল মডেল

class BkashProfileScreen extends StatelessWidget {
  const BkashProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // আমাদের তৈরি করা প্রোফাইল ডাটার লিস্টটিকে ৩টি আলাদা সেকশনে ফিল্টার করে নিচ্ছি
    final featureItems = ProfileItemModel.profileList.where((item) => item.section == 'Features').toList();
    final preferenceItems = ProfileItemModel.profileList.where((item) => item.section == 'Preferences').toList();
    final accountItems = ProfileItemModel.profileList.where((item) => item.section == 'Account').toList();

    return Scaffold(
      backgroundColor: Colors.white,
      // ১. উপরে bKash থিমের কাস্টম অ্যাপবার
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // ব্যাক বাটনে চাপ দিলে হোমে ফিরবে
        ),
        actions: [
          // ডানপাশের bKash লোগো (আইকন হিসেবে পাখি)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Image.asset(
              AssetPaths.bkashSplashPng, // আপনার সেই bKash PNG ইমেজের পাথ ভ্যারিয়েবল
              height: 28, // অ্যাপবারের সাইজ অনুযায়ী পারফেক্ট হাইট
              width: 28,
              color: Colors.white, // স্ক্রিনশটের মতো লোগোটিকে একদম সাদা দেখানোর জন্য
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- ২. TOP PROFILE HEADER ----------------
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // গোল প্রোফাইল ছবি
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, size: 40, color: Colors.white), // ডামি ইমেজ/আইকন
                  ),
                  const SizedBox(width: 16),
                  // নাম ও ফোন নাম্বার
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'jannat Al Naeem',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.flag, color: Colors.green, size: 16), // বাংলাদেশের পতাকার ডামি
                            SizedBox(width: 4),
                            Text('+880 1912 474177', style: TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // ডানপাশের Edit বাটন
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Edit', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            // Divider(thickness: 1, color: Colors.fromARGB(255, 240, 240, 240)),

            // ---------------- ৩. SECTIONS & LISTS ----------------

            // সেকশন ১: Set Your Transaction Features
            _buildSectionHeader('Set Your Transaction Features'),
            _buildProfileList(featureItems),

            // সেকশন ২: Select Your Preferences
            _buildSectionHeader('Select Your Preferences'),
            _buildProfileList(preferenceItems),

            // সেকশন ৩: Manage Your Account
            _buildSectionHeader('Manage Your Account'),
            _buildProfileList(accountItems),

            const SizedBox(height: 30), // নিচে কিছুটা অতিরিক্ত ফাঁকা জায়গা
          ],
        ),
      ),
    );
  }

  // হেডার টেক্সট বানানোর কাস্টম ফাংশন (কোড ক্লিন রাখার জন্য)
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 13,
          fontWeight: FontWeight.w600,
          //nested: true, // স্ক্রিনশটের মতো হালকা চ্যাপ্টা লুক দিতে
        ),
      ),
    );
  }

  // প্রতিটি সেকশনের অধীনে লিস্ট তৈরি করার কাস্টম ফাংশন
  Widget _buildProfileList(List<ProfileItemModel> items) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // আমাদের সেই পরিচিত স্ক্রোল কনফ্লিক্ট সলিউশন!
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          leading: Icon(item.icon, color: Colors.black87, size: 24),
          title: Text(
            item.title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          onTap: () {
            // প্রতিটি আইটেমের ক্লিকের লজিক এখানে দেওয়া যাবে
          },
        );
      },
    );
  }
}