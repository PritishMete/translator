import 'package:flutter/material.dart';

const String DETECT_LANGUAGE_OPTION = 'Detect Language';

class SelectLanguage extends StatefulWidget {
  final String title;
  final String? initialSelectedLanguage;
  final Function(String) onLanguageSelected;
  final bool showDetectLanguage;

  SelectLanguage({
    required this.title,
    this.initialSelectedLanguage,
    required this.onLanguageSelected,
    this.showDetectLanguage = false,
  });

  @override
  _SelectLanguage createState() => _SelectLanguage();
}

class _SelectLanguage extends State<SelectLanguage> {
  String? _selectedLanguage;
  TextEditingController _searchController = TextEditingController();

  final List<String> _recentLanguages = [
    'English',
    'Chinese (Simplified)',
    'Korean',
    'Japanese',
  ];

  final List<String> _allLanguages = [
    'Afrikaans', 'Albanian', 'Amharic', 'Arabic', 'Armenian',
    'Azerbaijani', 'Basque', 'Belarusian', 'Bengali', 'Bosnian',
    'Bulgarian', 'Burmese', 'Catalan', 'Cebuano', 'Chichewa',
    'Corsican', 'Croatian', 'Czech', 'Danish', 'Dutch',
    'Esperanto', 'Estonian', 'Filipino', 'Finnish', 'French',
    'Frisian', 'Galician', 'Georgian', 'German', 'Greek',
    'Gujarati', 'Haitian Creole', 'Hausa', 'Hawaiian', 'Hebrew',
    'Hindi', 'Hmong', 'Hungarian', 'Icelandic', 'Igbo',
    'Indonesian', 'Irish', 'Italian',
  ];

  List<String> _filteredLanguages = [];

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialSelectedLanguage;
    _filteredLanguages = _allLanguages;
    _searchController.addListener(_filterLanguages);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterLanguages() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredLanguages = _allLanguages
          .where((language) => language.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.grey[700]),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.title,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search language',
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              ),
            ),
          ),
          if (widget.title == 'Translate from' && widget.showDetectLanguage && _searchController.text.isEmpty) ...[
            _buildLanguageListItem(DETECT_LANGUAGE_OPTION, isSpecialOption: true),
            Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey[200]),
          ],
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_recentLanguages.isNotEmpty && _searchController.text.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
                      child: Text(
                        'Recent Languages',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  if (_searchController.text.isEmpty)
                    ..._recentLanguages.map((language) {
                      return _buildLanguageListItem(language, isRecent: true);
                    }).toList(),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
                    child: Text(
                      'All Languages',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ..._filteredLanguages.map((language) {
                    return _buildLanguageListItem(language);
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageListItem(String language, {bool isRecent = false, bool isSpecialOption = false}) {
    bool isSelected = _selectedLanguage == language;
    bool showDownloadIcon = false;
    if (!isSpecialOption) {
      showDownloadIcon = (isRecent && language != 'English') ||
          (!_recentLanguages.contains(language) && language != 'Afrikaans');
    }

    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
          title: Text(
            language,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? Colors.blue : (isSpecialOption ? Colors.blue : Colors.black),
              fontWeight: isSelected ? FontWeight.w600 : (isSpecialOption ? FontWeight.w500 : FontWeight.normal),
            ),
          ),
          leading: isSelected ? Icon(Icons.check, color: Colors.blue) : null,
          trailing: isSpecialOption
              ? Icon(Icons.auto_awesome_sharp, color: Colors.blue, size: 20)
              : (showDownloadIcon
              ? IconButton(
            icon: Icon(Icons.cloud_download_outlined, color: Colors.grey[600]),
            onPressed: () {
              print('Download language: $language');
            },
          )
              : null),
          onTap: () {
            setState(() {
              _selectedLanguage = language;
            });
            widget.onLanguageSelected(language);
            Navigator.pop(context);
          },
        ),
        if (!isSpecialOption)
          Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey[200]),
      ],
    );
  }
}