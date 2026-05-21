import 'package:flutter/material.dart';
import 'package:bkash_dummy_app/core/app_colors.dart';

import '../../../../core/app_paths.dart';
import '../../BkashMenuScreen/bkash_menu_screen.dart';

class HomeAppBarActions extends StatelessWidget {
  const HomeAppBarActions({super.key});

  @override
  Widget build(BuildContext context) {
    // // Search Icon, bkash logo IMAGE........................................
    return Row(
      // Row এর সাইজ যেন পুরো স্ক্রিন জুড়ে না ছড়ায়, শুধু আইকন দুটোর সমান জায়গা নেয়
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1) Search Icon,
        //  ১) সার্চ আইকন (Container-এর বদলে CircleAvatar দিয়ে সহজে করা হয়েছে)

        const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white,
          child: Icon(Icons.search_rounded, color: AppColors.primary),
        ),

        const SizedBox(width: 10),
        // 2) bkash logo IMAGE
        // ২) bKash লোগো ইমেজ (এখানেও CircleAvatar ব্যবহার করা হয়েছে)

        InkWell(
          onTap: (){
            // এখানে আমরা পরের ধাপে তৈরি করা মেনু স্ক্রিনে নেভিগেট করার কোড লিখবো:
             Navigator.push(
                 context,
                 MaterialPageRoute(builder: (context) => const BkashMenuScreen()
                 )
             );
          },
          borderRadius: BorderRadius.circular(20), // রিপল ইফেক্টটা যেন গোল হয়ে দেখায়
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            child: Image.asset(
              AssetPaths.bkashSplashPng,
              height: 25,
              width: 25,
              color: Colors.red,
            ),
          ),
        ),

        const SizedBox(width: 15), // ডানপাশের স্ক্রিনের বর্ডার থেকে গ্যাপ
      ],
    );
  }
}
