import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_02_phone.dart';
import 'screen_04_gender.dart';

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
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
                          ProgressBar(progress: 0.08, label: '8%'),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Text(
                        'How old are you?',
                        style: AppTextStyles.headlineLg(context).copyWith(color: AppColors.lightOnSurface),
                      ),

                      const SizedBox(height: 24),

                      TextField(
                        controller: _controller,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface),
                        decoration: InputDecoration(
                          hintText: 'How old are you?',
                          hintStyle: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.oliveBar, width: 2)),
                          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.lightPrimary, width: 2)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          BackIconButton(onTap: () => Navigator.pop(context)),
                        ],
                      ),
                      const SizedBox(height: 12),

                      PrimaryButton(
                        label: 'Next',
                        enabled: _hasInput,
                        onTap: _hasInput ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GenderScreen())) : null,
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

