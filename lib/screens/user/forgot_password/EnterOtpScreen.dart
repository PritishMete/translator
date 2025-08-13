import 'package:flutter/material.dart';

import 'SecureAccountScreen.dart';

class EnterOtpScreen extends StatefulWidget {
  @override
  _EnterOtpScreenState createState() => _EnterOtpScreenState();
}

class _EnterOtpScreenState extends State<EnterOtpScreen> {
  // To store the OTP digits
  final List<String> _otpDigits = ['', '', '', ''];
  // Keep track of which OTP box is currently focused/being typed into
  int _currentOtpBoxIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // TODO: Implement back button functionality
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Enter OTP Code',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  '🔐', // Lock emoji
                  style: TextStyle(fontSize: 24),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Check your email inbox for the OTP code we\'ve sent you. Enter the code below to proceed with resetting your password.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return _buildOtpBox(index);
              }),
            ),
            SizedBox(height: 24),
            Center(
              child: Text(
                'You can resend the code in 56 seconds',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ),
            SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context)=>SecureAccountScreen (),
                      ));
                },
                child: Text(
                  'Resend code',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue, // Or your primary color
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Spacer(), // Pushes the number pad to the bottom
            _buildNumberPad(),
            SizedBox(height: 16), // Bottom padding for the number pad
          ],
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    bool isSelected = _currentOtpBoxIndex == index;
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.grey[300]!,
          width: isSelected ? 2 : 1,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        _otpDigits[index],
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildNumberPad() {
    return Column(
      children: [
        _buildNumberPadRow(['1', '2', '3']),
        _buildNumberPadRow(['4', '5', '6']),
        _buildNumberPadRow(['7', '8', '9']),
        _buildNumberPadRow(['*', '0', 'backspace']),
      ],
    );
  }

  Widget _buildNumberPadRow(List<String> keys) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: keys.map((key) {
          return _buildNumberPadButton(key);
        }).toList(),
      ),
    );
  }

  Widget _buildNumberPadButton(String key) {
    return GestureDetector(
      onTap: () {
        _handleNumberPadTap(key);
      },
      child: Container(
        width: 80, // Adjust size as needed
        height: 80,
        decoration: BoxDecoration(
          // color: Colors.grey[100], // Optional: Add a subtle background to buttons
          borderRadius: BorderRadius.circular(40), // For round buttons
        ),
        alignment: Alignment.center,
        child: key == 'backspace'
            ? Icon(Icons.backspace_outlined, size: 30, color: Colors.black)
            : Text(
          key,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  void _handleNumberPadTap(String key) {
    setState(() {
      if (key == 'backspace') {
        if (_currentOtpBoxIndex > 0 || _otpDigits[_currentOtpBoxIndex].isNotEmpty) {
          if (_otpDigits[_currentOtpBoxIndex].isNotEmpty) {
            _otpDigits[_currentOtpBoxIndex] = '';
          } else if (_currentOtpBoxIndex > 0) {
            _currentOtpBoxIndex--;
            _otpDigits[_currentOtpBoxIndex] = '';
          }
        }
      } else if (_currentOtpBoxIndex < 4) {
        // Only allow digits 0-9 for OTP
        if (int.tryParse(key) != null) {
          _otpDigits[_currentOtpBoxIndex] = key;
          if (_currentOtpBoxIndex < 3) {
            _currentOtpBoxIndex++;
          }
        }
      }

      // Logic to automatically verify OTP when all fields are filled
      if (_otpDigits.every((digit) => digit.isNotEmpty)) {
        String enteredOtp = _otpDigits.join();
        print('Entered OTP: $enteredOtp');
        // TODO: Call your OTP verification API here
        // For example: if (verifyOtp(enteredOtp)) { navigate to next screen }
      }
    });
  }
}