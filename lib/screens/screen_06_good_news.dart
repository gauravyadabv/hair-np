import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_07_hair_goal.dart';

class GoodNewsScreen extends StatelessWidget {
  const GoodNewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightSurface,
      body: SafeArea(
        child: Column(
          children: [
            const TrayaHeader(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    // Top controls
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BackIconButton(onTap: () => Navigator.pop(context)),
                            CloseIconButton(onTap: () => Navigator.of(context).popUntil((r) => r.isFirst)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        StepTabs(states: [
                          StepTabState.active,
                          StepTabState.completed,
                          StepTabState.inactive,
                          StepTabState.inactive,
                        ]),
                        const SizedBox(height: 12),
                        ProgressBar(progress: 0.28, label: '28%'),
                      ],
                    ),

                    // Encouragement content - centered
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: AppColors.peachTint,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.thumb_up, color: AppColors.lightOnSurface, size: 32),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Good news!',
                            style: AppTextStyles.titleLg(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                          ),
                          const SizedBox(height: 8),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'At your age, ',
                                  style: AppTextStyles.headlineLg(context).copyWith(color: AppColors.lightOnSurface),
                                ),
                                TextSpan(
                                  text: 'results come faster and last longer.',
                                  style: AppTextStyles.headlineLg(context).copyWith(color: AppColors.forestGreen),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Continue button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HairGoalScreen())),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                          decoration: BoxDecoration(
                            color: AppColors.charcoal,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Continue hair test',
                                style: AppTextStyles.labelLg(context).copyWith(color: AppColors.onCharcoal),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward, color: AppColors.onCharcoal, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

