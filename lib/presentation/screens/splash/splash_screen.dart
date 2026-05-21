import 'package:bkash_dummy_app/core/app_colors.dart';
import 'package:bkash_dummy_app/core/app_paths.dart';
import 'package:bkash_dummy_app/presentation/screens/home/view/home_screen.dart';
import 'package:bkash_dummy_app/presentation/screens/login/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// SingleTickerProviderStateMixin -> অনবরত "টিক টিক" সিগন্যাল দিতে থাকে।
class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // এটি হলো আপনার সেই মূল ঘড়িটি
  late AnimationController _animController;

  // এটি হলো ঘড়ির কাঁটা (যা দেখে আমরা সময় বা পরিবর্তনটা বুঝতে পারি)।
  // স্ক্রিনের লোগো বা টেক্সটটা কীভাবে আবছা (Invisible) থেকে আস্তে আস্তে স্পষ্ট (Visible) হবে,
  // সেই মানটা (Value) হিসাব করে এই _fadeIn।
  late Animation<double> _fadeIn;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // ১. ঘড়ি সেটআপ (৮০০ মিলিসেকেন্ডের অ্যানিমেশন)
    _animController = AnimationController(
      // এর সহজ কাজ হলো স্ক্রিনের রিফ্রেশ রেটের (যেমন ৬০Hz বা ১২০Hz)
      // সাথে অ্যানিমেশনকে সিঙ্ক বা মিলানো।
      vsync: this, // screen er frame update er jonno use kora hoy
      duration: Duration(milliseconds: 800),
    );

    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeIn);

    // forward() শব্দের অর্থ হলো সামনের দিকে এগিয়ে যাওয়া। এই কোড দিয়ে আপনি Flutter-কে বলছেন:
    // "আমার তৈরি করা ৮০০ মিলিসেকেন্ডের ঘড়িটি (_animController)
    // এখন ০ থেকে শুরু করে সামনের দিকে চলা শুরু করুক এবং ৮০০ মিলিসেকেন্ড পার হয়ে ১-এ গিয়ে থামুক।"
    // অ্যানিমেশনটিকে বাস্তবে চালু বা স্টার্ট করার জন্য _animController.forward(); ব্যবহার করা হয়।"
    // ২. অ্যানিমেশন স্টার্ট (এটি প্রথম ৮০০ মিলিসেকেন্ডে শেষ হয়ে যাবে)
    _animController.forward();

    // ৩. স্ক্রিন হোল্ড লজিক (২ সেকেন্ড পর পরের পেজে চলে যাবে)
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        // ২ সেকেন্ড পূর্ণ হলে এই ভেতরের কোডটি রান করবে
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _animController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        // এটি Flutter-এর একটি বিল্ট-ইন উইজেট,
        // যার কাজই হলো কোনো জিনিসকে আবছা (Invisible) থেকে আস্তে আস্তে স্পষ্ট (Visible) করা।
        child: FadeTransition(
          opacity: _fadeIn,
          child: SizedBox(
            height: 100,
            width: 100,
            child: Image.asset(AssetPaths.bkashSplashPng),
          ),
        ),
      ),
    );
  }
}
