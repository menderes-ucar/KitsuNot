import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguageSelectionPage extends StatelessWidget {
  final Function(Locale) onLanguageSelected;

  const LanguageSelectionPage({super.key, required this.onLanguageSelected});

  @override
  Widget build(BuildContext context) {
    final languages = [
      {'name': 'Türkçe', 'locale': const Locale('tr'), 'flag': 'assets/flags/turkiye.png'},
      {'name': 'English', 'locale': const Locale('en'), 'flag': 'assets/flags/ingiltere.webp'},
      {'name': 'Español', 'locale': const Locale('es'), 'flag': 'assets/flags/ispanya.jpg'},
      {'name': 'Français', 'locale': const Locale('fr'), 'flag': 'assets/flags/fransa.webp'},
      {'name': 'Deutsch', 'locale': const Locale('de'), 'flag': 'assets/flags/almanya.webp'},
      {'name': 'Italiano', 'locale': const Locale('it'), 'flag': 'assets/flags/italya.jpg'},
    ];


    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF09ADFE), Color(0xFF138CE7), Color(0xFF2C13E7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Dil Seç / Choose Language",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  alignment: WrapAlignment.center,
                  children: languages.map((lang) {
                    return GestureDetector(
                      onTap: () => onLanguageSelected(lang['locale'] as Locale),
                      child: Container(
                        width: 140,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 100,
                              height: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Image.asset(
                                lang['flag'] as String,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              lang['name'] as String,
                              style: const TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
