import 'package:flutter/material.dart';
import 'package:bkash_dummy_app/core/app_colors.dart';
import 'home_app_bar.dart'; // আপনার বামপাশের নাম ও ব্যালেন্স উইজেট

import 'home_appbar_action.dart'; // আপনার ডানপাশের সার্চ ও লোগো উইজেট

// implements PreferredSizeWidget দেওয়া হয়েছে যাতে এটি AppBar হিসেবে কাজ করতে পারে
class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomHomeAppBar({super.key});

  // অ্যাপবারটির উচ্চতা বা হাইট কত হবে তা এখানে সুনির্দিষ্টভাবে বলে দিতে হবে
  @override
  Size get preferredSize => const Size.fromHeight(70); // আপনার সেই ৭০ পিক্সেল হাইট


  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      title: const HomeAppBar(), // বামপাশের অংশ (প্রোফাইল, নাম, ব্যালেন্স)
      automaticallyImplyLeading: false, // ব্যাক বাটন হাইড করা
      actions:  [
        HomeAppBarActions(), // ডানপাশের অংশ (সার্চ আইকন, লোগো)
      ],
    );
  }

}