import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../game.dart';

class DigitalClockWidget extends StatelessWidget {
  const DigitalClockWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameCubit, GameState>(
      buildWhen: (previous, current) {
        return previous.randomNumMap != current.randomNumMap;
      },
      builder: (context, state) {
        final clockStyle = GoogleFonts.baloo2(
          textStyle: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 70,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.black.withOpacity(0.5),
                offset: const Offset(2.0, 2.0),
              ),
            ],
          ),
        );
        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    // -If selectedHour is not greater than 9, it adds 0 to the beginning of the number.
                    state.selectedHour! > 9
                        ? '${state.selectedHour} :'
                        : '0${state.selectedHour} :',
                    style: clockStyle,
                  ),
                  Text(
                    // -If selectedMinute is 0 or 5, it adds 0 to the beginning of the number.
                    state.selectedMinute == 0 || state.selectedMinute == 5
                        ? ' 0${state.selectedMinute}'
                        : ' ${state.selectedMinute}',
                    style: clockStyle,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
