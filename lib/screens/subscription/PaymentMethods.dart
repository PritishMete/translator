import 'package:flutter/material.dart';
import 'Payment.dart';

class PaymentMethodsScreen extends StatefulWidget {
  @override
  _PaymentMethodsScreenState createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  Map<String, dynamic>? _selectedMethodDetails;

  @override
  Widget build(BuildContext context) {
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
          'Choose Payment Methods',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: Colors.black),
            onPressed: () {
              // TODO: Implement logic for adding a new payment method
              print('Add new payment method button pressed');
            },
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                _buildPaymentMethodTile(
                  'PayPal',
                  'yourname@example.com',
                  'assets/images/paypal.png',
                  'PayPal',
                ),
                _buildPaymentMethodTile(
                  'Google Pay',
                  'yourname@example.com',
                  'assets/images/google_pay.png', // Corrected path
                  'Google Pay',
                ),
                _buildPaymentMethodTile(
                  'Apple Pay',
                  'yourname@example.com',
                  'assets/images/apple_pay.png', // Corrected path
                  'Apple Pay',
                ),
                _buildPaymentMethodTile(
                  'Mastercard',
                  '••• •••• 9999',
                  'assets/images/mastercard.png',
                  'Mastercard',
                ),
                _buildPaymentMethodTile(
                  'Visa',
                  '••• •••• 9999',
                  'assets/images/visa.png',
                  'Visa',
                ),
                _buildPaymentMethodTile(
                  'American Express',
                  '••• •••• 9999',
                  'assets/images/amex.png', // Corrected path
                  'American Express',
                ),
              ],
            ),
          ),
          // Continue button
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedMethodDetails != null ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentFlowScreens(
                        selectedMethodName: _selectedMethodDetails!['name'],
                        selectedMethodDetails: _selectedMethodDetails!['details'],
                      ),
                    ),
                  );
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                child: Text(
                  'Continue',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodTile(String title, String subtitle, String iconPath, String value) {
    bool isSelected = _selectedMethodDetails?['name'] == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethodDetails = {
            'name': value,
            'details': subtitle,
          };
        });
      },
      child: Container(
        height: 100,
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(0),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Use Image.asset to display the image
            Image.asset(iconPath, width: 50, height: 50),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check, color: Colors.blue, size: 40,),
          ],
        ),
      ),
    );
  }
}