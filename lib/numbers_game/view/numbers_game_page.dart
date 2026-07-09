import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:confetti/confetti.dart';

import '../../audio/audio_manager.dart';
import '../../game/game.dart';
import '../../l10n/l10n.dart';
import '../../score/score.dart';
import '../numbers_game.dart';

class NumbersGamePage extends StatelessWidget {
  const NumbersGamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => NumbersRandomCharacters(),
      child: BlocProvider<NumbersCubit>(
        create: (context) => NumbersCubit(
          context.read<NumbersRandomCharacters>(),
        ),
        child: const NumbersGameView(),
    ));
  }
}

class NumbersGameView extends StatefulWidget {
  const NumbersGameView({super.key});

  @override
  State<NumbersGameView> createState() => _NumbersGameViewState();
}

class _NumbersGameViewState extends State<NumbersGameView> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 1));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final numbersCubit = context.read<NumbersCubit>();

    return Scaffold(
        body: BlocConsumer<NumbersCubit, NumbersState>(
              listenWhen: (previous, current) => current.score > previous.score || current.health < previous.health,
              listener: (context, state) {
                if (state.score > 0 && state.score % 10 == 0 && state.health > 0) {
                  _confettiController.play();
                }
                if (state.health == 0) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      final l10n = context.l10n;
                      context.read<ScoreCubit>().saveScore(gameType: 'numbers', score: state.score);
                      return AlertDialog(
                        content: GameDialog(
                          title: l10n.gamePageGameOver,
                          animation: 'game_over.json',
                          buttonText: l10n.gamePageGameOverRestart,
                          onPressed: () {
                            numbersCubit.gameOver();
                            Navigator.of(context).pop();
                          },
                        ),
                      );
                    },
                  );
                }
              },
              builder: (context, state) {
                if (state.options == null || state.correctIndex == null) {
                  return const SizedBox();
                }
                
                final correctChar = state.options![state.correctIndex!];

                return Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/1234_bg.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                    SafeArea(
                      child: Column(
                      children: [
                        Flexible(
                          child: Stack(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _NumbersScoreWidget(),
                                  Container(
                                    margin: const EdgeInsets.all(16.0),
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        _NumbersHealthWidget(),
                                        const SizedBox(width: 15),
                                        GameBackButton(
                                          iconColor: Colors.white,
                                          icon: Icons.arrow_back_rounded,
                                          onTap: () {
                                            Navigator.popUntil(
                                              context,
                                              (route) => route.isFirst,
                                            );
                                            numbersCubit.gameOver();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 80.0),
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                                    child: Text(
                                      correctChar,
                                      style: const TextStyle(
                                        fontSize: 80,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.redAccent,
                                        shadows: [
                                          Shadow(
                                            color: Colors.white,
                                            blurRadius: 10,
                                            offset: Offset(0, 0),
                                          ),
                                          Shadow(
                                            color: Colors.black45,
                                            blurRadius: 10,
                                            offset: Offset(4, 4),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(4, (index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: GestureDetector(
                                  onTap: () {
                                    if (index == state.correctIndex) {
                                      AudioManager().playSuccess();
                                      numbersCubit.answerTrue();
                                      showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (dialogContext) {
                                          return SimpleDialog(
                                            contentPadding: const EdgeInsets.all(10),
                                            children: <Widget>[
                                              GameDialog(
                                                title: context.l10n.gamePageCongratulations,
                                                animation: 'answer_true.json',
                                                buttonText: context.l10n.gamePageNext,
                                                onPressed: () {
                                                  numbersCubit.nextStage();
                                                  Navigator.pop(dialogContext);
                                                },
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    } else {
                                      AudioManager().playFail();
                                      numbersCubit.answerFalse();
                                      if (numbersCubit.state.health > 0) {
                                        showDialog(
                                          barrierDismissible: false,
                                          context: context,
                                          builder: (dialogContext) {
                                            return SimpleDialog(
                                              contentPadding: const EdgeInsets.all(10),
                                              children: <Widget>[
                                                GameDialog(
                                                  title: context.l10n.gamePageTryAgain,
                                                  animation: 'answer_false.json',
                                                  buttonText: context.l10n.gamePageTryAgain,
                                                  onPressed: () {
                                                    Navigator.pop(dialogContext);
                                                  },
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      }
                                    }
                                  },
                                  child: SizedBox(
                                    width: 110,
                                    height: 110,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(20),
                                          child: Image.asset(
                                            'assets/images/abcd_option_bg.png',
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            state.options![index],
                                            style: const TextStyle(
                                              fontSize: 50,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConfettiWidget(
                        confettiController: _confettiController,
                        blastDirectionality: BlastDirectionality.explosive,
                        shouldLoop: false,
                        colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange, Colors.purple],
                      ),
                    ),
                  ],
                );
              },
            ),
      );
    }
}

class _NumbersScoreWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NumbersCubit, NumbersState>(
      buildWhen: (previous, current) => previous.score != current.score,
      builder: (context, state) {
        return Container(
          margin: const EdgeInsets.all(16.0),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.star_rounded,
                color: Colors.amber,
                size: 32.0,
              ),
              const SizedBox(width: 8),
              Text(
                state.score.toString(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NumbersHealthWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NumbersCubit, NumbersState>(
      buildWhen: (previous, current) => previous.health != current.health,
      builder: (context, state) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            return Icon(
              index < state.health ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: Colors.red,
              size: 32.0,
            );
          }),
        );
      },
    );
  }
}

