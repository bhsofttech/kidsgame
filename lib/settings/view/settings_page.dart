import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/l10n.dart';
import '../../settings/settings.dart';
import '../../audio/audio_manager.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String? _language;
  bool _isMuted = false;

  @override
  void initState() {
    final settingsCubit = context.read<SettingsCubit>();
    _language = settingsCubit.state.selectedLanguage ?? 'en';
    _isMuted = settingsCubit.state.isAudioMuted;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settingsCubit = context.watch<SettingsCubit>();
    final bool isClockImageNumber = settingsCubit.state.settingsPageChooseImage ?? true;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.green.shade100,
            Colors.white,
          ],
        ),
      ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leadingWidth: 100,
            leading: Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  AudioManager().playClick();
                  Navigator.of(context).pop();
                  settingsCubit.chooseImage(settingsCubit.state.isClockImageNumber);
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                child: Text(l10n.backButton, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            title: Text(
              l10n.settingsPageTitle,
              style: GoogleFonts.baloo2(
                color: Colors.green.shade900,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: Center(
            child: FittedBox(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 10.0),
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Clock Type Selection
                  Column(
                    children: [
                      Text(
                        l10n.settingsPageNumberedOrUnnumbered,
                        style: GoogleFonts.baloo2(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          chooseImage(
                            onTap: () => settingsCubit.chooseImage(true),
                            isSelected: isClockImageNumber,
                            image: 'assets/images/clock_numbers_turtle.png',
                          ),
                          const SizedBox(width: 30),
                          chooseImage(
                            onTap: () => settingsCubit.chooseImage(false),
                            isSelected: !isClockImageNumber,
                            image: 'assets/images/clock_turtle.png',
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 15),
                  // Settings Controls Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                    // Language Selection
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SizedBox(
                          width: 320,
                          child: Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            alignment: WrapAlignment.center,
                            children: [
                              languageChip(l10n.settingsPageEnglish, 'en'),
                              languageChip(l10n.settingsPageTurkish, 'tr'),
                              languageChip(l10n.settingsPageHindi, 'hi'),
                              languageChip(l10n.settingsPageSpanish, 'es'),
                              languageChip(l10n.settingsPageFrench, 'fr'),
                              languageChip(l10n.settingsPageArabic, 'ar'),
                              languageChip(l10n.settingsPagePortuguese, 'pt'),
                              languageChip(l10n.settingsPageUrdu, 'ur'),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Audio Mute Toggle
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                              color: _isMuted ? Colors.grey : Colors.green.shade700,
                              size: 30,
                            ),
                            const SizedBox(width: 15),
                            Text(
                              'Sound',
                              style: GoogleFonts.baloo2(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade900,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Switch(
                              value: !_isMuted,
                              activeColor: Colors.green,
                              onChanged: (value) {
                                setState(() {
                                  _isMuted = !value;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                // Save Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    settingsCubit.changeClockImage(isClockImageNumber: isClockImageNumber);
                    settingsCubit.changeLanguage(_language ?? 'en');
                    settingsCubit.changeAudioMuted(_isMuted);
                    AudioManager().setMuted(_isMuted);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n.settingsPageSnackBarSaved,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.baloo2(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: Colors.green.shade800,
                        duration: const Duration(milliseconds: 1500),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        width: 300,
                      ),
                    );
                  },
                  child: Text(
                    l10n.settingsPageChangeButton,
                    style: GoogleFonts.baloo2(fontSize: 28, fontWeight: FontWeight.bold),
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

  Widget chooseImage({
    required VoidCallback onTap,
    required bool isSelected,
    required String image,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        AudioManager().playClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.green.shade800 : Colors.transparent,
            width: isSelected ? 5 : 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.green.shade200,
                    blurRadius: 10,
                    spreadRadius: 2,
                  )
                ]
              : [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            image,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget languageChip(String label, String langCode) {
    final isSelected = _language == langCode;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        AudioManager().playClick();
        setState(() {
          _language = langCode;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.green.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 3))]
              : [],
        ),
        child: Text(
          label,
          style: GoogleFonts.baloo2(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}
