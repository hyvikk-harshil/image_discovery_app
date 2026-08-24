import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class PremiumGuard extends GetMiddleware {
  // Let's pretend this variable checks if a user paid for premium features
  final bool isPremiumUser = false;

  @override
  RouteSettings? redirect(String? route) {
    // If they are NOT premium, stop them and redirect to a payment page!
    if (!isPremiumUser) {
      Get.snackbar("Premium Feature", "Please upgrade to access high-quality images.");
      return const RouteSettings(name: AppRoutes.dashboard); // Send them back
    }

    return null; // Return null means everything is fine, let them pass!
  }
}