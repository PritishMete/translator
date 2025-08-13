import 'package:flutter/material.dart';
import 'SelectLanguage.dart'; // Import the new screen

class ConversationScreensDemo extends StatefulWidget {
  @override
  _ConversationScreensDemoState createState() => _ConversationScreensDemoState();
}

class _ConversationScreensDemoState extends State<ConversationScreensDemo> {
  final PageController _pageController = PageController();

  String _selectedLanguage1 = 'Korean';
  String _selectedLanguage2 = 'English';

  bool _isTopMicListening = false;
  bool _isBottomMicListening = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Function to navigate to language selection and update selected language
  void _navigateToLanguageSelection(bool isFromLanguage) async {
    final String? selectedLanguage = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectLanguage(
          title: isFromLanguage ? 'Translate from' : 'Translate to',
          initialSelectedLanguage: isFromLanguage ? _selectedLanguage1 : _selectedLanguage2,
          onLanguageSelected: (language) {
            if (isFromLanguage) {
              setState(() {
                _selectedLanguage1 = language;
              });
            } else {
              setState(() {
                _selectedLanguage2 = language;
              });
            }
          },
        ),
      ),
    );

    if (selectedLanguage != null) {
      if (isFromLanguage) {
        setState(() {
          _selectedLanguage1 = selectedLanguage;
        });
      } else {
        setState(() {
          _selectedLanguage2 = selectedLanguage;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            print('Back button pressed');
          },
        ),
        title: Text(
          'Conversation',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              print('More options pressed');
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: PageView(
        controller: _pageController,
        children: [
          // Remove SingleChildScrollView here if you want Expanded to work.
          // SingleChildScrollView( // Removed SingleChildScrollView wrapping _buildConversationScreen
          _buildConversationScreen(
            topText: '',
            bottomText: 'Speak now...',
            isBottomTextHint: true,
          ),
          // ),
          // SingleChildScrollView( // Removed SingleChildScrollView
          _buildConversationScreen(
            topText: '감사합니다',
            bottomText: 'Thank you',
            isBottomTextHint: false,
          ),
          // ),
          // SingleChildScrollView( // Removed SingleChildScrollView
          _buildConversationScreen(
            topText: '천만에요',
            bottomText: 'You\'re welcome',
            isBottomTextHint: false,
          ),
          // ),
        ],
      ),
    );
  }

  Widget _buildConversationScreen({
    required String topText,
    required String bottomText,
    required bool isBottomTextHint,
  }) {
    return Column( // This main Column will now manage the two halves using Expanded
      children: [
        // Top blue section for the first language/microphone
        Expanded( // <-- RE-INTRODUCED Expanded
          child: Container(
            color: Colors.blue,
            child: Column(
              children: [
                // Text content area (now with SingleChildScrollView if text overflows)
                Expanded( // This Expanded is for the text content within the blue half
                  child: Center(
                    child: topText.isEmpty
                        ? Container() // Empty space when no text
                        : SingleChildScrollView( // <-- ADDED SingleChildScrollView here for text overflow
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          topText,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                ),
                // Controls area
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side - Speaker and Copy buttons
                      Row(
                        children: [
                          _buildPlaybackControlIcon(
                              icon: Icons.volume_up, iconColor: Colors.white, borderColor: Colors.white),
                          SizedBox(width: 16),
                          _buildPlaybackControlIcon(
                              icon: Icons.copy, iconColor: Colors.white, borderColor: Colors.white),
                        ],
                      ),
                      // Right side - Language dropdown and Microphone
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => _navigateToLanguageSelection(true),
                            child: Row(
                              children: [
                                Text(
                                  _selectedLanguage1,
                                  style: TextStyle(color: Colors.white, fontSize: 18),
                                ),
                                Icon(Icons.keyboard_arrow_down, color: Colors.white),
                              ],
                            ),
                          ),
                          SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isTopMicListening = !_isTopMicListening;
                                if (_isTopMicListening) {
                                  _isBottomMicListening = false;
                                  print('Top mic started listening!');
                                } else {
                                  print('Top mic stopped listening!');
                                }
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isTopMicListening ? Icons.graphic_eq : Icons.mic,
                                color: Colors.blue,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Bottom white section for the second language/microphone
        Expanded( // <-- RE-INTRODUCED Expanded
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                // Text content area (now with SingleChildScrollView if text overflows)
                Expanded( // This Expanded is for the text content within the white half
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SingleChildScrollView( // <-- ADDED SingleChildScrollView here for text overflow
                        child: Text(
                          bottomText,
                          style: TextStyle(
                            fontSize: isBottomTextHint ? 24 : 32,
                            color: isBottomTextHint ? Colors.grey[400] : Colors.black,
                            fontWeight: isBottomTextHint ? FontWeight.w400 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Controls area
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side - Speaker and Copy buttons
                      Row(
                        children: [
                          _buildPlaybackControlIcon(
                              icon: Icons.volume_up, iconColor: Colors.black, borderColor: Colors.grey[400]!),
                          SizedBox(width: 16),
                          _buildPlaybackControlIcon(
                              icon: Icons.copy, iconColor: Colors.black, borderColor: Colors.grey[400]!),
                        ],
                      ),
                      // Right side - Language dropdown and Microphone
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => _navigateToLanguageSelection(false),
                            child: Row(
                              children: [
                                Text(
                                  _selectedLanguage2,
                                  style: TextStyle(color: Colors.black, fontSize: 18),
                                ),
                                Icon(Icons.keyboard_arrow_down, color: Colors.black),
                              ],
                            ),
                          ),
                          SizedBox(width: 16),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isBottomMicListening = !_isBottomMicListening;
                                if (_isBottomMicListening) {
                                  _isTopMicListening = false;
                                  print('Bottom mic started listening!');
                                } else {
                                  print('Bottom mic stopped listening!');
                                }
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isBottomMicListening ? Icons.graphic_eq : Icons.mic,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Adjusted _buildPlaybackControlIcon to use explicit border/background colors
  Widget _buildPlaybackControlIcon({IconData? icon, Color? iconColor, Color? backgroundColor, Color? borderColor, double borderWidth = 2}) {
    return GestureDetector(
      onTap: () {
        print('${icon == Icons.volume_up ? 'Speaker' : 'Copy'} button pressed');
        // TODO: Implement speaker/copy functionality
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent, // Default to transparent if no background
          shape: BoxShape.circle,
          border: borderColor != null ? Border.all(color: borderColor, width: borderWidth) : null, // Add border if specified
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
    );
  }
}

// Ensure you have language_selection_screen.dart as well:
// (Code for language_selection_screen.dart is provided in the previous response)