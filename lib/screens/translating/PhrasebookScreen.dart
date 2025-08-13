import 'package:flutter/material.dart';
import 'SelectLanguage.dart'; // Import the LanguageSelectionScreen

class PhrasebookScreen extends StatefulWidget {
  @override
  _PhrasebookScreenState createState() => _PhrasebookScreenState();
}

class _PhrasebookScreenState extends State<PhrasebookScreen> {
  String _sourceLanguage = 'English';
  String _targetLanguage = 'Japanese';
  TextEditingController _searchController = TextEditingController();

  // Mock data for phrases and their translations
  // In a real app, this would come from a database or API.
  final Map<String, Map<String, String>> _phrasebookData = {
    'Hello': {
      'Japanese': 'こんにちは', // konnichiwa
      'Korean': '안녕하세요', // annyeonghasyeoyo
      'Chinese': '你好', // nǐ hǎo
    },
    'Good morning': {
      'Japanese': 'おはようございます', // ohayou gozaimasu
      'Korean': '좋은 아침', // joeun achim
      'Chinese': '早上好', // zǎoshang hǎo
    },
    'Good afternoon': {
      'Japanese': 'こんにちは', // konnichiwa
      'Korean': '좋은 오후', // joeun ohu
      'Chinese': '下午好', // xiàwǔ hǎo
    },
    'Good evening': {
      'Japanese': 'こんばんは', // konbanwa
      'Korean': '좋은 저녁', // joeun jeonyeok
      'Chinese': '晚上好', // wǎnshàng hǎo
    },
    'How are you?': {
      'Japanese': 'お元気ですか？', // o-genki desu ka?
      'Korean': '어떻게 지내세요?', // eotteoke jinaeseyo?
      'Chinese': '你好吗', // nǐ hǎo ma
    },
    'What\'s your name?': {
      'Japanese': 'お名前は何ですか？', // onamae wa nan desu ka?
      'Korean': '이름이 뭐예요?', // ireumi mwoyeyo?
      'Chinese': '你叫什么名字', // nǐ jiào shénme míngzì
    },
    'Nice to meet you': {
      'Japanese': 'はじめまして', // hajimemashite
      'Korean': '만나서 반가워요', // mannaseo bangawoyo
      'Chinese': '很高兴认识你', // hěn gāoxìng rènshì nǐ
    },
    'Goodbye': {
      'Japanese': 'さようなら', // sayounara
      'Korean': '안녕히 계세요', // annyeonghi gyeseyo
      'Chinese': '再见', // zàijiàn
    },
  };

  // Helper function to navigate to the LanguageSelectionScreen
  Future<void> _navigateToLanguageSelection(bool isSourceLanguage) async {
    final selectedLanguage = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectLanguage(
          title: isSourceLanguage ? 'Translate from' : 'Translate to',
          initialSelectedLanguage: isSourceLanguage ? _sourceLanguage : _targetLanguage,
          onLanguageSelected: (language) {
            setState(() {
              if (isSourceLanguage) {
                _sourceLanguage = language;
              } else {
                _targetLanguage = language;
              }
            });
          },
        ),
      ),
    );

    // This part ensures the state is updated even if the user
    // navigates back without explicitly tapping the language.
    if (selectedLanguage != null) {
      setState(() {
        if (isSourceLanguage) {
          _sourceLanguage = selectedLanguage;
        } else {
          _targetLanguage = selectedLanguage;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get the list of all available phrases (the keys of the map)
    final List<String> allPhrases = _phrasebookData.keys.toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey[800]),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Greetings and Introductions',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.grey[800]),
            onPressed: () {
              // TODO: Implement search functionality
              print('Search button pressed');
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Language selection dropdowns
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLanguageDropdown(_sourceLanguage, true),
                Icon(Icons.compare_arrows, color: Colors.grey[500]),
                _buildLanguageDropdown(_targetLanguage, false),
              ],
            ),
          ),
          // Phrase list
          Expanded(
            child: ListView.builder(
              itemCount: allPhrases.length,
              itemBuilder: (context, index) {
                final String phrase = allPhrases[index];
                final String? translation = _phrasebookData[phrase]?[_targetLanguage];
                return _buildPhraseListItem(phrase, translation ?? 'N/A');
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageDropdown(String currentLanguage, bool isSource) {
    return GestureDetector(
      onTap: () => _navigateToLanguageSelection(isSource),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(
              currentLanguage,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Widget _buildPhraseListItem(String phrase, String translation) {
    return Column(
      children: [
        ListTile(
          title: Text(
            phrase,
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          subtitle: Text(
            translation,
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
        ),
        Divider(height: 1),
      ],
    );
  }
}