import 'package:bkash_dummy_app/core/app_colors.dart';
import 'package:bkash_dummy_app/core/app_paths.dart';
import 'package:bkash_dummy_app/presentation/screens/home/widget/home_app_bar.dart';
import 'package:bkash_dummy_app/presentation/screens/home/widget/menu_grid.dart';
import 'package:flutter/material.dart';

import '../widget/app_bar.dart';
import '../widget/home_appbar_action.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
        CustomHomeAppBar(),


      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            MenuGrid(),
            SizedBox(height: 16),
            Image.asset(AssetPaths.offerBannerPng),
          ],
        ),
      ),
    );
  }
}
