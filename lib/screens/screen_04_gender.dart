import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_03_age.dart';
import 'screen_05_stage.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? _selected;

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
                            StepTabState.active,
                            StepTabState.inactive,
                            StepTabState.inactive,
                            StepTabState.inactive,
                          ]),
                          const SizedBox(height: 12),
                          ProgressBar(progress: 0.18, label: '18%'),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Text(
                        'Gender',
                        style: AppTextStyles.headlineLg(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() => _selected = 'male');
                                Future.delayed(const Duration(milliseconds: 150), () {
                                  if (mounted) {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const HairStageScreen()));
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: _selected == 'male' ? AppColors.oliveBar : AppColors.lightSurfaceVariant,
                                  border: Border.all(
                                    color: _selected == 'male' ? AppColors.oliveBar : AppColors.lightOutline,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    'Male',
                                    style: AppTextStyles.labelLg(context).copyWith(
                                      color: _selected == 'male' ? AppColors.onOliveBar : AppColors.lightOnSurface,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() => _selected = 'female');
                                Future.delayed(const Duration(milliseconds: 150), () {
                                  if (mounted) {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const HairStageScreen()));
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: _selected == 'female' ? AppColors.oliveBar : AppColors.lightSurfaceVariant,
                                  border: Border.all(
                                    color: _selected == 'female' ? AppColors.oliveBar : AppColors.lightOutline,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    'Female',
                                    style: AppTextStyles.labelLg(context).copyWith(
                                      color: _selected == 'female' ? AppColors.onOliveBar : AppColors.lightOnSurface,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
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

