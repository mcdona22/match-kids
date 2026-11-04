import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/screen_subheading.dart';
import 'package:little_star_flashcards/features/multiply/presentation/multiply_practice_controller.dart';
import 'package:loggy/loggy.dart';

class PracticeSessionView extends HookConsumerWidget with UiLoggy {
  const PracticeSessionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemList =
        ref.watch(multiplyPracticeControllerProvider).problemList;

    loggy.debug('Problem view. Problem list is $problemList');
    return Column(
      children: [
        const ScreenSubheading(subtitle: "Let's go"),
        FilledButton(
          child: const Text('End Practice'),
          onPressed: () {
            ref.read(multiplyPracticeControllerProvider.notifier).endPractice();
          },
        ),
        ...problemList
            .map((problem) => Text('${problem.op1} x ${problem.op2} = ?'))
      ],
    );
  }
}
