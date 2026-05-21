import 'package:bkash_dummy_app/core/app_colors.dart';
import 'package:bkash_dummy_app/core/app_strings.dart';
import 'package:flutter/material.dart';

import '../../BkashProfileScreen/bkash_profile_screen.dart';
import 'balance_check_button.dart';

class HomeAppBar extends StatefulWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();
}

class _HomeAppBarState extends State<HomeAppBar> {

  @override
  Widget build(BuildContext context) {
    // circular image, name, balance check button...............................
    return InkWell(
      onTap: (){

        // এখানে আমরা পরের ধাপে তৈরি করা প্রোফাইল স্ক্রিনে নেভিগেট করবো:
        Navigator.push(context, MaterialPageRoute(builder: (context) => const BkashProfileScreen()));
      },// ১. ক্লিক করার সময় bKash-এর থিম কালারের একটা হালকা ছটা বা ঢেউ দেখা যাবে
      splashColor: AppColors.primary.withOpacity(0.2),
      // ২. চেপে ধরে রাখলে হালকা একটু হাইলাইট হবে
      highlightColor: AppColors.primary.withOpacity(0.1),
      // ৩. ক্লিক ইফেক্টের কোণগুলো যেন চারকোনা না হয়ে হালকা গোল দেখায়
      borderRadius: BorderRadius.circular(12),
      child: Container(
        child: Row(
          children: [
            //1) circular image
            CircleAvatar(radius: 22, child: Icon(Icons.person, size: 20)),
            SizedBox(width: 10),
            // 2) name, balance check button
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: .start,
              children: [
                // name
                Text(
                  AppStrings.userName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.iconCircleBg,
                  ),
                ),
                // balance check button
                BalanceCheckButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
