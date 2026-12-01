import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_11_stress.dart';

class DandruffScreen extends StatelessWidget {
  const DandruffScreen({super.key});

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
                          ProgressBar(progress: 0.44, label: '44%'),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Do you have dandruff?',
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: AppColors.lightOutline)),
                        ),
                        child: Column(
                          children: [
                            _DandruffOption(
                              label: 'No',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StressScreen())),
                            ),
                            _DandruffOption(
                              label: 'Mild dandruff (small white flakes)',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StressScreen())),
                            ),
                            _DandruffOption(
                              label: 'Heavy dandruff (sticky dandruff found in nails on scratching or visible on clothes)',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StressScreen())),
                            ),
                            _DandruffOption(
                              label: 'Diagnosed with Psoriasis / Seborrheic Dermatitis',
                              subtitle: 'A skin condition that causes red, dry patches on your scalp.',
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StressScreen())),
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

class _DandruffOption extends StatelessWidget {
  final String label;
  final String? subtitle;
  final VoidCallback onTap;

  const _DandruffOption({required this.label, this.subtitle, required this.onTap});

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
          crossAxisAlignment: subtitle != null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(top: subtitle != null ? 4 : 0),
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.lightOnSurfaceVariant, width: 1.5),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(subtitle!, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

