import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/card_wrapper.dart';
import 'package:little_star_flashcards/core/presentation/numeric_text_edit_widget.dart';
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

    final activeIndex = useState<int?>(null);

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
                  return ProblemView(
                    problem: problem,
                    onTap: () => activeIndex.value = index,
                    isActive: activeIndex.value == index,
                  );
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
  const ProblemView(
      {required this.problem,
      this.isActive = false,
      required this.onTap,
      super.key});

  final Problem problem;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answerController =
        useTextEditingController(text: problem.answer?.toString() ?? '');

    useEffect(() {
      if (isActive) {
        answerController.text = problem.answer?.toString() ?? '';
      }
      return null;
    }, [isActive, problem.answer]);

    final style = Theme.of(context).textTheme.titleLarge;
    return Container(
      color: isActive
          // ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
          ? Theme.of(context).colorScheme.primaryContainer
          : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UiDimensions.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: UiDimensions.xs,
            horizontal: UiDimensions.sm,
          ),
          child: Row(
            spacing: UiDimensions.largeGap,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              SizedBox(
                width: 140.0,
                child: Row(
                  spacing: 12.0,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(problem.op1.toString(), style: style),
                    Text('x', style: style),
                    Text(problem.op2.toString(), style: style),
                    if (isActive || problem.answer != null)
                      Text(
                        '=',
                        style: style,
                      ),
                  ],
                ),
              ),
              SizedBox(
                width: 100.0,
                child: isActive
                    ? NumericTextEditWidget(
                        label: '',
                        controller: answerController,
                        enabled: isActive,
                      )
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          problem.answer?.toString() ?? '',
                          style: style?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
