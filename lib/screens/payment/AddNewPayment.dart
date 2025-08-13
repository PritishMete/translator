import 'package:flutter/material.dart';

class AddNewPayment extends StatefulWidget {
  @override
  _AddNewPayment createState() => _AddNewPayment();
}

class _AddNewPayment extends State<AddNewPayment> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _accountHolderNameController = TextEditingController();
  final _cvvController = TextEditingController();

  String? _selectedExpiryMonth;
  String? _selectedExpiryYear;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _accountHolderNameController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void _savePaymentMethod() {
    if (_formKey.currentState!.validate()) {
      // Create a map with the new card details
      final newCardDetails = {
        'name': 'New Card',
        'subtitle': '•••• •••• ${_cardNumberController.text.substring(_cardNumberController.text.length - 4)}',
        'iconPath': 'assets/images/mastercard.png', // Or dynamically determine icon
        'isConnected': true,
      };

      // Pop the screen and pass the new card details back
      Navigator.pop(context, newCardDetails);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Add New Payment',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code_scanner, color: Colors.black),
            onPressed: () {
              // TODO: Implement card scanning feature
              print('Card scanner button pressed');
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Card Number'),
                  SizedBox(height: 8),
                  _buildTextField(
                    controller: _cardNumberController,
                    hintText: 'Enter card number',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 16) {
                        return 'Please enter a valid card number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  _buildLabel('Account Holder Name'),
                  SizedBox(height: 8),
                  _buildTextField(
                    controller: _accountHolderNameController,
                    hintText: 'Enter account holder name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter account holder name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Expiry Date'),
                            SizedBox(height: 8),
                            _buildExpiryDropdowns(),
                          ],
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('CVV'),
                            SizedBox(height: 8),
                            _buildTextField(
                              controller: _cvvController,
                              hintText: '•••',
                              keyboardType: TextInputType.number,
                              maxLength: 3,
                              validator: (value) {
                                if (value == null || value.length != 3) {
                                  return 'Enter 3 digits';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32),
                  Text(
                    'Supported Payments:',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPaymentLogo('assets/images/mastercard.png'),
                      _buildPaymentLogo('assets/images/visa.png'),
                      _buildPaymentLogo('assets/images/amazon.png'),
                      _buildPaymentLogo('assets/images/amex.png'),
                      _buildPaymentLogo('assets/images/jcb.png'),
                    ],
                  ),
                  SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _savePaymentMethod,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Save',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String? hintText,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      decoration: InputDecoration(
        hintText: hintText,
        counterText: '',
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      validator: validator,
    );
  }

  Widget _buildExpiryDropdowns() {
    List<String> months = List.generate(12, (index) => (index + 1).toString().padLeft(2, '0'));
    List<String> years = List.generate(10, (index) => (DateTime.now().year + index).toString().substring(2));

    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
            hint: Text('MM'),
            value: _selectedExpiryMonth,
            items: months.map((String month) {
              return DropdownMenuItem<String>(
                value: month,
                child: Text(month),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedExpiryMonth = newValue;
              });
            },
            validator: (value) {
              if (value == null) {
                return 'Required';
              }
              return null;
            },
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
            hint: Text('YY'),
            value: _selectedExpiryYear,
            items: years.map((String year) {
              return DropdownMenuItem<String>(
                value: year,
                child: Text(year),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedExpiryYear = newValue;
              });
            },
            validator: (value) {
              if (value == null) {
                return 'Required';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentLogo(String assetPath) {
    return Expanded(
      child: Image.asset(assetPath, height: 20),
    );
  }
}