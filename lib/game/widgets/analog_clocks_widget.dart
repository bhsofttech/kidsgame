import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../audio/audio_manager.dart';
import '../../l10n/l10n.dart';
import '../../score/score.dart';
import '../game.dart';

class AnalogClocksWidget extends StatefulWidget {
  const AnalogClocksWidget({super.key});

  @override
  State<AnalogClocksWidget> createState() => _AnalogClocksWidgetState();
}

class _AnalogClocksWidgetState extends State<AnalogClocksWidget> {
  Timer? _idleTimer;
  bool _showHint = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _idleTimer?.cancel();
    setState(() {
      _showHint = false;
    });
    _idleTimer = Timer(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _showHint = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: BlocListener<GameCubit, GameState>(
        listenWhen: (previous, current) {
          return previous.randomNumMap != current.randomNumMap ||
                 previous.health != current.health;
        },
        listener: (context, state) {
          _startTimer();
        },
        child: BlocBuilder<GameCubit, GameState>(
          buildWhen: (previous, current) {
          return previous.randomNumMap != current.randomNumMap;
        },
        builder: (context, state) {
          return ColoredBox(
            color: Colors.transparent,
            child: Row(
              children: _analogClocksWidget(
                state.randomNumMap,
              ),
            ),
          );
        },
      ),
      ),
    );
  }

  List<Widget> _analogClocksWidget(Map<int, int>? randomNumMap) {
    final List<Widget> analogClocks = [];
    randomNumMap!.forEach((key, value) {
      analogClocks.add(
        _AnalogClocksWidgetBuild(
          hourHand: key,
          minuteHand: value,
          showHint: _showHint,
        ),
      );
    });

    return analogClocks;
  }
}

class _AnalogClocksWidgetBuild extends StatefulWidget {
  const _AnalogClocksWidgetBuild({this.hourHand, this.minuteHand, this.showHint = false});

  final int? hourHand;
  final int? minuteHand;
  final bool showHint;

  @override
  State<_AnalogClocksWidgetBuild> createState() => _AnalogClocksWidgetBuildState();
}

class _AnalogClocksWidgetBuildState extends State<_AnalogClocksWidgetBuild> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }

  @override
  void didUpdateWidget(_AnalogClocksWidgetBuild oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showHint && context.read<GameCubit>().state.selectedHour == widget.hourHand) {
      _pulseController.repeat(reverse: true);
    } else {
      _pulseController.animateTo(0.0);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gameCubit = context.read<GameCubit>();
    final l10n = context.l10n;

    return Flexible(
      child: TweenAnimationBuilder<Offset>(
        tween: Tween<Offset>(begin: const Offset(0, 500), end: Offset.zero),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutBack,
        builder: (context, offset, child) {
          return Transform.translate(
            offset: offset,
            child: ScaleTransition(
               scale: Tween<double>(begin: 1.0, end: 1.1).animate(
                 CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
               ),
               child: child,
            ),
          );
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.6),
                    blurRadius: 25,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: AnalogClockBuild(
                hourHand: widget.hourHand,
                minuteHand: widget.minuteHand,
              ),
            ),
            Center(
              child: SizedBox(
                height: 110,
                width: 110,
                child: InkWell(
                  customBorder: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                  onTap: () {
                    AudioManager().playClick();
                    if (answerTrue(gameCubit)) {
                      AudioManager().playSuccess();
                      answerTrueReturn(gameCubit, l10n, context);
                    } else {
                      AudioManager().playFail();
                      // -If the selected hour is wrong, it will work.
                      gameCubit.answerFalse();
                      showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) {
                          return SimpleDialog(
                            contentPadding: const EdgeInsets.all(10),
                          children: <Widget>[
                            if (healthZero(gameCubit))
                              answerFalseAndHealthZero(gameCubit, l10n, context)
                            else
                              answerFalse(l10n, context),
                          ],
                        );
                      },
                    );
                    } // close else block
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool answerTrue(gameCubit) => gameCubit.state.selectedHour == widget.hourHand;

  void answerTrueReturn(gameCubit, l10n, BuildContext context) {
    AudioManager().playSuccess();
    gameCubit.answerTrue();
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return SimpleDialog(
          contentPadding: const EdgeInsets.all(10),
          children: <Widget>[
            GameDialog(
              title: l10n.gamePageCongratulations,
              animation: 'answer_true.json',
              buttonText: l10n.gamePageNext,
              onPressed: () {
                gameCubit.nextStage();
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  bool healthZero(gameCubit) => gameCubit.state.health == 0;

  GameDialog answerFalseAndHealthZero(gameCubit, l10n, BuildContext context) {
    return GameDialog(
      title: l10n.gamePageGameOver,
      animation: 'game_over.json',
      buttonText: l10n.gamePageGameOverRestart,
      onPressed: () {
        final scoreCubit = context.read<ScoreCubit>();
        scoreCubit.saveScore(
          gameType: 'clock',
          score: gameCubit.state.score,
        );
        gameCubit.gameOver();
        Navigator.pop(context);
      },
    );
  }

  GameDialog answerFalse(l10n, BuildContext context) {
    return GameDialog(
      title: l10n.gamePageTryAgain,
      animation: 'answer_false.json',
      buttonText: l10n.gamePageTryAgain,
      onPressed: () {
        Navigator.pop(context);
      },
    );
  }
}
