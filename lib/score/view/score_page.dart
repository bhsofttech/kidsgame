import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/l10n.dart';
import '../../audio/audio_manager.dart';
import '../score.dart';

class ScorePage extends StatelessWidget {
  const ScorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<ScoreCubit, ScoreState>(
      builder: (context, state) {
        if (state is ScoreInitial) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator())
          );
        } else if (state is ScoreLoaded) {
          final scoreState = state.score;
          return ScoreLoadWidget(
            l10n: l10n,
            scoreState: scoreState,
          );
        } else {
          return Scaffold(
            body: Center(
              child: Text(l10n.appErrorText),
            )
          );
        }
      },
    );
  }
}

class ScoreLoadWidget extends StatelessWidget {
  const ScoreLoadWidget({
    super.key,
    required this.l10n,
    required this.scoreState,
  });

  final AppLocalizations l10n;
  final Score scoreState;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/home_page_grass.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  leadingWidth: 100,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        AudioManager().playClick();
                        Navigator.of(context).pop();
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
                    l10n.scorePageTitle,
                    style: GoogleFonts.baloo2(
                      color: Colors.green.shade900,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(child: _GameScoreCard(
                                  title: 'Clock Game',
                                  score: scoreState.clockScore,
                                  dateTime: scoreState.clockDateTime,
                                  l10n: l10n,
                                  imagePath: 'assets/images/clock_selection.png',
                                )),
                                const SizedBox(width: 15),
                                Expanded(child: _GameScoreCard(
                                  title: 'ABCD Game',
                                  score: scoreState.abcdScore,
                                  dateTime: scoreState.abcdDateTime,
                                  l10n: l10n,
                                  imagePath: 'assets/images/abcd_selection.png',
                                )),
                                const SizedBox(width: 15),
                                Expanded(child: _GameScoreCard(
                                  title: '1234 Game',
                                  score: scoreState.numbersScore,
                                  dateTime: scoreState.numbersDateTime,
                                  l10n: l10n,
                                  imagePath: 'assets/images/1234_selection.png',
                                )),
                                const SizedBox(width: 15),
                                Expanded(child: _GameScoreCard(
                                  title: l10n.gameSelectionFruits,
                                  score: scoreState.fruitsScore,
                                  dateTime: scoreState.fruitsDateTime,
                                  l10n: l10n,
                                  imagePath: 'assets/fruits/apple.png',
                                )),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),
                          ClearButtonWidget(l10n: l10n),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ClearButtonWidget extends StatelessWidget {
  const ClearButtonWidget({
    super.key,
    required this.l10n,
  });

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red.shade600,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: const StadiumBorder(),
        elevation: 5,
      ),
      onPressed: () {
        AudioManager().playClick();
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return SimpleDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              contentPadding: const EdgeInsets.all(20),
              children: <Widget>[
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.red.shade600,
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Center(
                      child: Text(
                        l10n.dialogAreYouSure,
                        style: GoogleFonts.baloo2(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    l10n.dialogClearScoreAttentionText,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 20,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        AudioManager().playClick();
                        Navigator.pop(context);
                      },
                      child: Text(
                        l10n.dialogCancelButton,
                        style: GoogleFonts.baloo2(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      ),
                      onPressed: () {
                        AudioManager().playClick();
                        context.read<ScoreCubit>().clearScore();
                        Navigator.pop(context);
                      },
                      child: Text(
                        l10n.dialogClearButton,
                        style: GoogleFonts.baloo2(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
      child: Text(
        l10n.dialogClearButton,
        style: GoogleFonts.baloo2(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _GameScoreCard extends StatelessWidget {
  const _GameScoreCard({
    required this.title,
    required this.score,
    required this.dateTime,
    required this.l10n,
    required this.imagePath,
  });

  final String title;
  final int? score;
  final String? dateTime;
  final AppLocalizations l10n;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      color: Colors.white.withValues(alpha: 0.9),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 10),
            FittedBox(
              child: Text(
                title,
                style: GoogleFonts.baloo2(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade900,
                ),
              ),
            ),
            const SizedBox(height: 5),
            FittedBox(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: Colors.amber,
                    size: 24.0,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    (score ?? 0).toString(),
                    style: GoogleFonts.baloo2(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            FittedBox(
              child: Text(
                (dateTime == 'noData' || dateTime == null)
                    ? l10n.scorePageNoData
                    : dateTime!,
                style: GoogleFonts.baloo2(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.green.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
