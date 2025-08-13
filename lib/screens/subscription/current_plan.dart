import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'PaymentMethods.dart';

class CurrentPlan extends StatefulWidget {
  @override
  _CurrentPlan createState() => _CurrentPlan();
}

class _CurrentPlan extends State<CurrentPlan> {
  // Removed _isYearlySelected as this screen is for the current plan, not selection.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[350],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Billing & Subscription',
          style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column( // Replaced Container with Column for a cleaner layout
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Plan details container
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(height: 40),
                            Center(
                              child: Text(
                                'Lingify Premium',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            SizedBox(height: 16),
                            // Price section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  '\$49.9', // Using static monthly price for a "current plan" screen
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '/ year',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 24),
                            Divider(
                              color: Colors.grey[300],
                              height: 1,
                              thickness: 2,
                              indent: 0,
                              endIndent: 0,
                            ),
                            SizedBox(height: 24),
                            // Features list
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                children: [
                                  _buildBenefitRow('Ad-free experience'),
                                  _buildBenefitRow('Unlimited translation'),
                                  _buildBenefitRow('Unlimited offline translation'),
                                  _buildBenefitRow('Expanded history storage'),
                                  _buildBenefitRow('Unlock premium content'),
                                  _buildBenefitRow('Priority customer support'),
                                ],
                              ),
                            ),
                            SizedBox(height: 24),
                            Divider( // Line above the current plan text
                              color: Colors.grey[300],
                              height: 1,
                              thickness: 2,
                              indent: 0,
                              endIndent: 0,
                            ),
                            SizedBox(height: 24),
                            Center(
                              child: Text(
                                'Your Current plan',
                                style: TextStyle(
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                            children: [
                              TextSpan(
                                text: 'Your subscription will expire on December 1, 2026.\n',
                              ),
                              TextSpan(
                                text: 'Renew or cancel your subscription ',
                              ),
                              TextSpan(
                                text: 'here.',
                                style: TextStyle(
                                  color: Colors.blue,
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w600,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // TODO: Implement navigation to subscription management
                                    print('Tapped on "here"');
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(
            Icons.check,
            color: Colors.black,
            size: 20,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}