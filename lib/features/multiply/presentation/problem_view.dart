import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/numeric_text_edit_widget.dart';
import 'package:little_star_flashcards/core/ui/ui_dimensions.dart';
import 'package:little_star_flashcards/features/multiply/data/problem.dart';
import 'package:loggy/loggy.dart';

class ProblemView extends HookConsumerWidget with UiLoggy {
  const ProblemView(
      {required this.problem,
      this.isActive = false,
      required this.onTap,
      required this.onUpdate,
      this.answerMode = false,
      super.key});

  final Problem problem;
  final bool isActive;
  final VoidCallback onTap;
  final ValueChanged<int?> onUpdate;
  final bool answerMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final answerController =
        useTextEditingController(text: problem.answer?.toString() ?? '?');
    final focusNode = useFocusNode();

    useEffect(() {
      if (isActive) {
        final textValue = problem.answer?.toString() ?? ' ? ';
        answerController.text = textValue;
        answerController.selection =
            TextSelection(baseOffset: 0, extentOffset: textValue.length);
        focusNode.requestFocus();
      }

      return null;
    }, [isActive]);

    useEffect(() {
      void handleFocusChange() {
        if (!focusNode.hasFocus || true) {
          loggy.debug('Focus lost');
          if (!focusNode.hasFocus && isActive) {
            final parsedValue = int.tryParse(answerController.text);
            onUpdate(parsedValue);
          }
        }
      }

      focusNode.addListener(handleFocusChange);
      return () => focusNode.removeListener(handleFocusChange);
    }, [isActive, answerController, onUpdate]);

    final style = Theme.of(context).textTheme.titleLarge;
    return Container(
      color: isActive
          // ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
          ? Theme.of(context)
              .colorScheme
              .primaryContainer
              .withValues(alpha: 0.4)
          : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UiDimensions.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: UiDimensions.xs,
            horizontal: UiDimensions.sm,
          ),
          child: Column(
            children: [
              Row(
                spacing: UiDimensions.largeGap,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  SizedBox(
                    width: 120.0,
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
                            focusNode: focusNode,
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
                  ),
                  if (answerMode)
                    if (problem.answer != null)
                      Icon(
                          problem.answer == problem.op1 * problem.op2
                              ? Icons.check
                              : Icons.cancel_outlined,
                          color: problem.answer == problem.op1 * problem.op2
                              ? colorScheme.secondary
                              : colorScheme.error)
                ],
              ),
              if (isActive)
                Row(
                  spacing: UiDimensions.lg,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.save),
                      onPressed: () {
                        final parsedAnswer =
                            int.tryParse(answerController.text);
                        onUpdate(parsedAnswer);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.cancel),
                      onPressed: () => onUpdate(null),
                    ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}
