import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_06_good_news.dart';

class HairStageScreen extends StatefulWidget {
  const HairStageScreen({super.key});

  @override
  State<HairStageScreen> createState() => _HairStageScreenState();
}

class _HairStageScreenState extends State<HairStageScreen> {
  String? _selected;

  final _stages = [
    'Stage-1',
    'Stage-2',
    'Stage-3',
    'Stage-4',
    'Stage-5',
    'Stage-6',
    'Coin Size Patch',
    'Heavy Hair Fall',
  ];

  Widget _buildStageIllustration(int index) {
    final colors = [
      [const Color(0xFF212121), const Color(0xFFD9534F)],
      [const Color(0xFF212121), const Color(0xFFD97B6C)],
      [const Color(0xFF212121), const Color(0xFFE27D60)],
      [const Color(0xFF212121), const Color(0xFFE27D60)],
      [const Color(0xFF212121), const Color(0xFFE27D60)],
      [const Color(0xFFE27D60), const Color(0xFFE27D60)],
      [const Color(0xFF212121), const Color(0xFFE27D60)],
      [const Color(0xFF212121), null],
    ];
    return Row(
      children: [
        _HairIcon(stage: index, hairColor: colors[index][0]!),
        const SizedBox(width: 12),
        _HairIconBack(stage: index, patchColor: colors[index].length > 1 ? colors[index][1] : null),
      ],
    );
  }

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
                          ProgressBar(progress: 0.24, label: '24%'),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Which image best describes your hair fall?',
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 12),

                      ...List.generate(_stages.length, (i) {
                        final stageName = _stages[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _selected = stageName);
                              Future.delayed(const Duration(milliseconds: 150), () {
                                if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => const GoodNewsScreen()));
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.lightSurfaceVariant,
                                border: Border.all(
                                  color: _selected == stageName ? AppColors.oliveBar : AppColors.lightOutline,
                                  width: _selected == stageName ? 2 : 1,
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
                                        color: _selected == stageName ? AppColors.oliveBar : AppColors.lightOnSurfaceVariant,
                                        width: _selected == stageName ? 5 : 1.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(stageName, style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurface)),
                                  ),
                                  _buildStageIllustration(i),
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

class _HairIcon extends StatelessWidget {
  final int stage;
  final Color hairColor;

  const _HairIcon({required this.stage, required this.hairColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: CustomPaint(painter: _HairFrontPainter(stage: stage, hairColor: hairColor)),
    );
  }
}

class _HairFrontPainter extends CustomPainter {
  final int stage;
  final Color hairColor;

  _HairFrontPainter({required this.stage, required this.hairColor});

  @override
  void paint(Canvas canvas, Size size) {
    final skinPaint = Paint()..color = const Color(0xFFE8C39E);
    final bodyPaint = Paint()..color = const Color(0xFF3F3F3F);
    // face
    canvas.drawCircle(Offset(size.width / 2, size.height * 0.45), size.width * 0.23, skinPaint);
    // body
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.23, size.height * 0.73, size.width * 0.55, size.height * 0.23), const Radius.circular(4)), bodyPaint);

    // hair
    final hairPaint = Paint()..color = hairColor;
    if (stage < 5) {
      final path = Path();
      path.moveTo(size.width * 0.27, size.height * 0.41);
      path.quadraticBezierTo(size.width * 0.5, size.height * 0.18, size.width * 0.73, size.height * 0.41);
      path.close();
      canvas.drawPath(path, hairPaint);
    }
    // stage 5 (bald sides only)
    if (stage == 4) {
      canvas.drawLine(Offset(size.width * 0.27, size.height * 0.43), Offset(size.width * 0.27, size.height * 0.36), Paint()..color = hairColor..strokeWidth = 3);
      canvas.drawLine(Offset(size.width * 0.73, size.height * 0.43), Offset(size.width * 0.73, size.height * 0.36), Paint()..color = hairColor..strokeWidth = 3);
    }

    // dandruff lines for stage 7 (heavy hair fall)
    if (stage == 7) {
      final linePaint = Paint()..color = const Color(0xFF757575)..strokeWidth = 1.2;
      canvas.drawLine(Offset(size.width * 0.18, size.height * 0.32), Offset(size.width * 0.25, size.height * 0.36), linePaint);
      canvas.drawLine(Offset(size.width * 0.82, size.height * 0.32), Offset(size.width * 0.75, size.height * 0.36), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HairIconBack extends StatelessWidget {
  final int stage;
  final Color? patchColor;

  const _HairIconBack({required this.stage, this.patchColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: CustomPaint(painter: _HairBackPainter(stage: stage, patchColor: patchColor)),
    );
  }
}

class _HairBackPainter extends CustomPainter {
  final int stage;
  final Color? patchColor;

  _HairBackPainter({required this.stage, this.patchColor});

  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()..color = const Color(0xFF3F3F3F);
    final headPaint = Paint()..color = const Color(0xFF212121);
    final cx = size.width / 2;
    final cy = size.height / 2;

    // body ellipse
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, size.height * 0.55), width: size.width * 0.65, height: size.height * 0.55), bodyPaint);
    // head
    if (stage < 5) {
      canvas.drawCircle(Offset(cx, size.height * 0.41), size.width * 0.23, headPaint);
    } else {
      // bald = skin color
      canvas.drawCircle(Offset(cx, size.height * 0.41), size.width * 0.23, Paint()..color = const Color(0xFFE27D60));
    }

    // patch
    if (patchColor != null && stage < 5) {
      final patchRadii = [0.0, 0.09, 0.09, 0.14, 0.18, 0.0, 0.057, 0.0];
      final r = patchRadii[stage];
      if (r > 0) {
        canvas.drawCircle(Offset(cx + (stage == 6 ? size.width * 0.07 : 0), size.height * 0.34), size.width * r, Paint()..color = patchColor!);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

