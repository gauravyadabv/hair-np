import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_03_age.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  final _controller = TextEditingController();
  bool _hasInput = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _hasInput = _controller.text.trim().isNotEmpty);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
                      // Top controls
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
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
                          ProgressBar(progress: 0.04, label: '4%'),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Question content
                      Text(
                        'Phone Number',
                        style: AppTextStyles.headlineLg(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 24),

                      // Phone input
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: AppColors.oliveBar, width: 2)),
                        ),
                        child: Row(
                          children: [
                            // India flag + code
                            Row(
                              children: [
                                SizedBox(
                                  width: 28,
                                  height: 20,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(2),
                                    child: CustomPaint(painter: IndiaFlagPainter()),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '+91',
                                  style: AppTextStyles.bodyLg(context).copyWith(
                                    color: AppColors.lightOnSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ],
                            ),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                keyboardType: TextInputType.phone,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface),
                                decoration: InputDecoration(
                                  hintText: 'Phone Number',
                                  hintStyle: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      PrimaryButton(
                        label: 'Next',
                        enabled: _hasInput,
                        onTap: _hasInput ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AgeScreen())) : null,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        '*Your contact details will be used by Traya hair coach to reach out to you via call/sms/whatsapp.',
                        style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant),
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

class IndiaFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height / 3;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, h), Paint()..color = const Color(0xFFFF9933));
    canvas.drawRect(Rect.fromLTWH(0, h, size.width, h), Paint()..color = Colors.white);
    canvas.drawRect(Rect.fromLTWH(0, h * 2, size.width, h), Paint()..color = const Color(0xFF138808));
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.height * 0.22, Paint()..color = const Color(0xFF000080)..style = PaintingStyle.stroke..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

