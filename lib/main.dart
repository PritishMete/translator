import 'package:flutter/material.dart';
import 'package:translator_app/screens/payment/PaymentMethods.dart';
import 'package:translator_app/screens/subscription/current_plan.dart';
import 'package:translator_app/screens/subscription/plans.dart';
import 'screens/translating/PhrasebookScreen.dart';
import 'screens/user/forgot_password/ForgotPasswordScreen.dart';
import 'screens/translating/camera.dart';

void main() {
  runApp(const MyApp()); // Added const here
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Added const constructor



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'translator App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Roboto',
      ),
      // home: const GroceryHomeScreen(),
      home:  CurrentPlan(), // Use your new screen widget

      // Use your new screen widget
    );
  }
}