import 'package:flutter/material.dart';
import 'AddNewPayment.dart';

class PaymentMethods extends StatefulWidget {
  @override
  _PaymentMethods createState() => _PaymentMethods();
}

class _PaymentMethods extends State<PaymentMethods> {
  // A list to hold the connected payment methods
  List<Map<String, dynamic>> _connectedMethods = [
    {
      'name': 'PayPal',
      'subtitle': 'andrew.ainsley@yourdomain.com',
      'iconPath': 'assets/images/paypal.png',
    },
    {
      'name': 'Google Pay',
      'subtitle': 'andrew.ainsley@yourdomain.com',
      'iconPath': 'assets/images/google_pay.png',
    },
    {
      'name': 'Apple Pay',
      'subtitle': 'andrew.ainsley@yourdomain.com',
      'iconPath': 'assets/images/apple_pay.png',
    },
    {
      'name': 'Mastercard',
      'subtitle': '•••• •••• 9999',
      'iconPath': 'assets/images/mastercard.png',
    },
    {
      'name': 'Visa',
      'subtitle': '•••• •••• 9999',
      'iconPath': 'assets/images/visa.png',
    },
    {
      'name': 'American Express',
      'subtitle': '••• •••• 9999',
      'iconPath': 'assets/images/amex.png',
    },
  ];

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
          'Payment Methods',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _connectedMethods.length,
              itemBuilder: (context, index) {
                final method = _connectedMethods[index];
                return _buildConnectedPaymentMethodTile(
                  method['name'],
                  method['subtitle'],
                  method['iconPath'],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.add, size: 24),
                label: Text(
                  'Add New Payment',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () async {
                  // Await the result from the AddNewPayment screen
                  final newPaymentMethod = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddNewPayment(),
                    ),
                  );

                  // If a result was returned, add it to the list
                  if (newPaymentMethod != null && newPaymentMethod is Map<String, dynamic>) {
                    setState(() {
                      _connectedMethods.add(newPaymentMethod);
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectedPaymentMethodTile(String title, String subtitle, String iconPath) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Image.asset(iconPath, width: 40, height: 40),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            'Connected',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}