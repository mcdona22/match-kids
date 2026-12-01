import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/centred_constrained_widget.dart';
import 'package:little_star_flashcards/core/presentation/hero_with_graphic_view.dart';
import 'package:little_star_flashcards/core/presentation/screen_title.dart';
import 'package:little_star_flashcards/core/presentation/screen_utils.dart';
import 'package:little_star_flashcards/core/theme/toggle_theme_mode_button.dart';
import 'package:little_star_flashcards/core/ui/screen_names.dart';
import 'package:little_star_flashcards/core/ui/ui_dimensions.dart';
import 'package:little_star_flashcards/features/multiply/presentation/configuration_view.dart';
import 'package:little_star_flashcards/features/multiply/presentation/multiply_practice_controller.dart';
import 'package:little_star_flashcards/features/multiply/presentation/performance_view.dart';
import 'package:little_star_flashcards/features/multiply/presentation/practice_session_view.dart';
import 'package:loggy/loggy.dart';

class MultiplyScreen extends HookConsumerWidget with UiLoggy {
  const MultiplyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final practiceController = ref.watch(multiplyPracticeControllerProvider);

    return Scaffold(
      appBar: ScreenUtils.createAppBar(
        context,
        const ScreenTitle(label: multiplyScreenTitle),
        actions: const [ToggleThemModeButton()],
      ),
      body: CentredConstrainedWidget(
        alignment: Alignment.topCenter,
        maxWidth: UiDimensions.centreConstrainedWidth,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final contentHeight = constraints.maxHeight;

            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 700),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              child: practiceController.testMode
                  ? SizedBox(
                      key: const ValueKey('practice-view'),
                      height: contentHeight * 0.95,
                      child: const PracticeSessionView(),
                    )
                  : const Column(
                      key: ValueKey('configure-view'),
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: UiDimensions.largeGap,
                      children: [
                        HeroWithGraphicView(
                          showGraphic: true,
                          graphicPath: 'assets/images/multiply.webp',
                          heroTag: '$multiplyScreenTitle-hero',
                        ),
                        ConfigurationView(),
                        PerformanceView(),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
