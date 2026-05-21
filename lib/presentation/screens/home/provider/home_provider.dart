import 'package:bkash_dummy_app/data/model/home_menu_item_model.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  final List<HomeMenuItemModel> _allItems = HomeMenuItemModel.sampleData;

  bool _isExpanded = false;
  bool get isExpanded => _isExpanded;

// ৫. স্ক্রিনে কয়টা আইটেম দেখা যাবে (সবগুলো নাকি শুধু প্রথম ৮টি)—তা এই লজিক দিয়ে ঠিক করা হয়।
  List<HomeMenuItemModel> get visibleItems {
    // বড় অবস্থায় থাকলে সব আইটেম দেখাবে
    if (_isExpanded) {
      return _allItems;
    }
    // ছোট অবস্থায় থাকলে শুধু প্রথম ৮টি আইটেম দেখাবে
    else {
      return _allItems.take(8).toList();
    }
  }
// ৬. "আরও দেখুন" বাটনে চাপ দিলে মেনু বড় থেকে ছোট বা ছোট থেকে বড় করার ফাংশন।
  void toggleExpanded() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }
}