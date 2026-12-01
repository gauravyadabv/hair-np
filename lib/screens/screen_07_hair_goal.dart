import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_08_extent.dart';

class HairGoalScreen extends StatelessWidget {
  const HairGoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightSurface,
      body: SafeArea(
        child: Column(
          children: [
            const TrayaHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                            StepTabState.completed,
                            StepTabState.active,
                            StepTabState.inactive,
                            StepTabState.inactive,
                          ]),
                          const SizedBox(height: 12),
                          ProgressBar(progress: 0.28, label: '28%'),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'What is your current hair goal?',
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: AppColors.lightOutline)),
                        ),
                        child: Column(
                          children: [
                            _GoalOption(
                              label: 'Stop Hairfall only',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HairExtentScreen())),
                            ),
                            _GoalOption(
                              label: 'Stop Hairfall + Regrow Hair',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HairExtentScreen())),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Info callout
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.warmCream,
                          border: Border.all(color: AppColors.lightOutline),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.infoAmber, size: 22),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Knowing your goal will help us customize your kit better.',
                                style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalOption extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _GoalOption({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.lightOutline)),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.lightOnSurfaceVariant, width: 1.5),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface)),
            ),
          ],
        ),
      ),
    );
  }
}

