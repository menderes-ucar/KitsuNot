import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class Ayarlar extends StatefulWidget {
  final Function(Locale)? setLocale;
  const Ayarlar({super.key, this.setLocale});

  @override
  State<Ayarlar> createState() => _AyarlarState();
}

class _AyarlarState extends State<Ayarlar> {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.settings),
        backgroundColor: const Color(0xFF138CE7),
      ),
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dil Seçimi
              const SizedBox(height: 10),
              Text(
                loc.chooseLanguage,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  _languageButton('Türkçe', Locale('tr')),
                  _languageButton('English', Locale('en')),
                  _languageButton('Español', Locale('es')),
                  _languageButton('Français', Locale('fr')),
                  _languageButton('Deutsch', Locale('de')),
                  _languageButton('Italiano', Locale('it')),
                ],
              ),

              const SizedBox(height: 30),

              // Başlık: Premium ile eklenecek özellikler
              Text(
                loc.upcomingFeatures,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(loc.feature1, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 6),
              Text(loc.feature2, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 6),
              Text(loc.feature3, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 6),
              Text(loc.feature4, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 6),
              Text(loc.feature5, style: const TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageButton(String label, Locale locale) {
    return ElevatedButton(
      onPressed: () {
        widget.setLocale?.call(locale); // MaterialApp rebuild olur
        // setState() kaldırıldı
      },
      child: Text(label),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        backgroundColor: Colors.white70,
        foregroundColor: Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
