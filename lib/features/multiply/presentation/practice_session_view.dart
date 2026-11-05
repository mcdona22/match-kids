import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/card_wrapper.dart';
import 'package:little_star_flashcards/core/presentation/screen_subheading.dart';
import 'package:little_star_flashcards/core/ui/ui_dimensions.dart';
import 'package:little_star_flashcards/features/multiply/data/problem.dart';
import 'package:little_star_flashcards/features/multiply/presentation/multiply_practice_controller.dart';
import 'package:loggy/loggy.dart';

class PracticeSessionView extends HookConsumerWidget with UiLoggy {
  const PracticeSessionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemList =
        ref.watch(multiplyPracticeControllerProvider).problemList;

    loggy.debug('Problem view. Problem list is $problemList');

    final mediaQueryHeight = MediaQuery.sizeOf(context).height;
    loggy.debug('media query height is $mediaQueryHeight');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UiDimensions.md),
      child: Column(
        spacing: UiDimensions.largeGap,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const ScreenSubheading(subtitle: "Attempt these problems"),

          // main content

          Expanded(
            child: CardWrapper(
              child: ListView.separated(
                padding: const EdgeInsets.all(UiDimensions.md),
                itemCount: problemList.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: UiDimensions.sm),
                itemBuilder: (context, index) {
                  final problem = problemList[index];
                  return ProblemView(problem: problem);
                },
              ),
            ),
          ),

          // Footer
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                ref
                    .read(multiplyPracticeControllerProvider.notifier)
                    .endPractice();
              },
              child: const Text('End Practice'),
            ),
          ),
        ],
      ),
    );
  }
}

class ProblemView extends HookConsumerWidget with UiLoggy {
  const ProblemView({required this.problem, super.key});

  final Problem problem;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Text(
      '${problem.op1} x ${problem.op2} = ?',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            letterSpacing: 4.0,
          ),
      textAlign: TextAlign.center,
    );
  }
}
