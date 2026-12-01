import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_09_duration.dart';

class HairExtentScreen extends StatefulWidget {
  const HairExtentScreen({super.key});

  @override
  State<HairExtentScreen> createState() => _HairExtentScreenState();
}

class _HairExtentScreenState extends State<HairExtentScreen> {
  String? _selected;

  final _options = [
    {
      'label': 'Mild',
      'img': 'https://lh3.googleusercontent.com/aida/ALJJyrDc2_ywuSOF5BeWAYN2GeM3bUjxSHBFSR7DTZPCs39Ai-iWpIcCgXr-rCgOxteIRYBiGYvxjrv-1UVAkKBn_iIT0PMUniWCP1-sAAXwD8kCcfyHIbUL8Jzoqe6lHGxb5wY3Ovx4Nup8edxfVHokCNqD30Khlx1Wq3rZGVYZANk6iI31h0GiERFgVpinEx3yzuEdTl-2V4V9BLXTf8eYCSba2x8TT0vAJmLrfzmYe3glDeokHnRD',
    },
    {
      'label': 'Moderate',
      'img': 'https://lh3.googleusercontent.com/aida/ALJJyrA_RNu7Z7xETgiW2UoiBSWHTiwbaZ3oc2doOlZqrSCpjehAt4MxWWIbxE016AskA5M752GmHIY8mON7u2ZMpBVZKaxLb30XzhYK8gajK00jX4rfPg9DkUhR3JxTqJnWwXd0Z2bdpsQ3WV2fqmEgzzqQN01u4eUHjxgSFFwzwVU1KdYoV_l780eU9PpOYxHsAx1iRl5jCsb7fr8zZd8Clb1QfIt1V2azv03pIy1Js80olnVnIMOa0vpiEZco',
    },
    {
      'label': 'Severe',
      'img': 'https://lh3.googleusercontent.com/aida/ALJJyrAHG8cRLKAfW1AaBXCiNC16o0rki18qllInTXOwJN-Yh3BaHIY2Qr0BIvIyDdHsGoVvUAXZocFiG3XeJ5GS34hdVV6QVPr2nmovbqEOJj1KkePeTrFP459k9IkqPenXIwjlsBVJHIowrCQqxAZM5KldKtmNrJMUZu3L-GeRHW-vEP_xTrnEQY70JeLKqvaxVLK7ZrMWnfaBIzSds0uUCwFHpBYrkPv8xL4JY0sBmaeQvLbADiiO8SUujQ',
    },
  ];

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

                      const SizedBox(height: 12),

                      Text(
                        'What is the extent of your hairfall?',
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 12),

                      ...List.generate(_options.length, (i) {
                        final opt = _options[i];
                        final label = opt['label']!;
                        final img = opt['img']!;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _selected = label);
                              Future.delayed(const Duration(milliseconds: 150), () {
                                if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const HairDurationScreen()));
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.lightSurfaceVariant,
                                border: Border.all(
                                  color: _selected == label ? AppColors.oliveBar : AppColors.lightOutline,
                                  width: _selected == label ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _selected == label ? AppColors.oliveBar : AppColors.lightOnSurfaceVariant,
                                        width: _selected == label ? 5 : 1.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(label, style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface)),
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                      imageUrl: img,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) => Container(
                                        width: 80,
                                        height: 80,
                                        color: AppColors.lightSurfaceVariant,
                                      ),
                                      errorWidget: (_, __, ___) => Container(
                                        width: 80,
                                        height: 80,
                                        color: AppColors.lightSurfaceVariant,
                                        child: const Icon(Icons.image, color: AppColors.lightOnSurfaceVariant),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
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

