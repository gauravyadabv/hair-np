import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_14_energy.dart';

class AcidityScreen extends StatelessWidget {
  const AcidityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      'No',
      'Sometimes (1-2 times a week or when I eat out)',
      'Often (3+ times a week)',
    ];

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
                          const StepTabs(states: [
                            StepTabState.completed,
                            StepTabState.completed,
                            StepTabState.active,
                            StepTabState.inactive,
                          ]),
                          const SizedBox(height: 12),
                          const ProgressBar(progress: 0.75, label: '75%'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Do you have Gas, Acidity or Bloating?',
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: AppColors.lightOutline)),
                        ),
                        child: Column(
                          children: options
                              .map(
                                (opt) => RadioListOption(
                                  label: opt,
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const EnergyScreen()),
                                  ),
                                ),
                              )
                              .toList(),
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

