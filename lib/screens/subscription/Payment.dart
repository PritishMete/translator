import 'package:flutter/material.dart';
import 'dart:ui'; // Import the dart:ui library for ImageFilter

enum PaymentState {
  review,
  processing,
  congratulations,
}

class PaymentFlowScreens extends StatefulWidget {
  final String selectedMethodName;
  final String selectedMethodDetails;

  PaymentFlowScreens({
    required this.selectedMethodName,
    required this.selectedMethodDetails,
  });

  @override
  _PaymentFlowScreensState createState() => _PaymentFlowScreensState();
}

class _PaymentFlowScreensState extends State<PaymentFlowScreens> {
  PaymentState _currentState = PaymentState.review;

  // Mock data
  double _yearlyPrice = 49.99;

  void _processPayment() {
    setState(() {
      _currentState = PaymentState.processing;
    });
    Future.delayed(Duration(seconds: 3), () {
      setState(() {
        _currentState = PaymentState.congratulations;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // The main content of the screen is the Review Summary
    Widget mainContent = _buildReviewSummaryScreen();

    // The processing state will be a blurred overlay on top of the main content
    if (_currentState == PaymentState.processing) {
      return Stack(
        children: [
          // The main screen content, which will be blurred by the layer above
          mainContent,

          // The blurred overlay and the processing dialog
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: Colors.black.withOpacity(0.4), // Adjust opacity for dimming
                child: Center(
                  child: Container(
                    width: 250,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Processing Payment...',
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    } else if (_currentState == PaymentState.congratulations) {
      return _buildCongratulationsScreen();
    } else {
      // Return the review summary screen for the 'review' state
      return mainContent;
    }
  }

  // The rest of the methods (_buildReviewSummaryScreen, _buildCongratulationsScreen, etc.)
  // should remain as they were in the last response.
  Widget _buildReviewSummaryScreen() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Review Summary',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.grey[50],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(left: 20),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.only(topRight: Radius.circular(16.0), bottomLeft: Radius.circular(10.0)),
                        ),
                        child: Text(
                          'Save 17%',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '\$${_yearlyPrice.toStringAsFixed(2)}',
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
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                  ),
                  SizedBox(height: 24),
                  _buildBenefitRow('Ad-free experience'),
                  _buildBenefitRow('Unlimited translation'),
                  _buildBenefitRow('Unlimited offline translation'),
                  _buildBenefitRow('Expanded history storage'),
                  _buildBenefitRow('Unlock premium content'),
                  _buildBenefitRow('Priority customer support'),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text('Selected Payment Method', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
            child: Container(
              height: 100,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(width: 40, height: 24, color: Colors.grey[300]),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text('${widget.selectedMethodName} ${widget.selectedMethodDetails}'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child:
                    Text(
                      'Change',
                      style: TextStyle(
                        fontSize: 19,
                        color: Colors.blue,
                      ),),
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _processPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                ),
                child: Text('Confirm Payment - \$${_yearlyPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCongratulationsScreen() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  children: [
                    Container(
                      width: 200,
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/payment_done.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'Congratulations!',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'You\'re Now a Lingify Premium Member!',
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Benefits Unlocked:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),
          _buildBenefitRow('Ad-free experience'),
          _buildBenefitRow('Unlimited translation'),
          _buildBenefitRow('Unlimited offline translation'),
          _buildBenefitRow('Expanded history storage'),
          _buildBenefitRow('Unlock premium content'),
          _buildBenefitRow('Priority customer support'),
          SizedBox(height: 24),
          Divider(height: 1),
          SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Your subscription will automatically renew annually unless canceled. Manage your subscription in your account settings.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                ),
                child: Text('Start Exploring Premium Features', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        children: [
          Icon(Icons.check, color: Colors.blue),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}