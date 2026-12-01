import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'screen_16_assessment_report.dart';

class ScalpPhotoScreen extends StatelessWidget {
  const ScalpPhotoScreen({super.key});

  static const _sampleScalpUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrAtzzUc4T20g2uXVgwYt_DUYSpj5YO8aoaNFKfo0rWt5sV8Uglo6UW-_ZBo7WtOD-TdAI7O2yrnfOMWMbkUAD9vZhBxv_9t-EbqYWWHO7PydhO1ydFvuGQqgnrdkcOOgjk9rKoNr9HJzwU_AMd8ZMaL190onqIVGdhSRm3khWib69Z9kfKVZ4VEtSaKVqZHusqzxNEKxqOcHWAA-Ef8qsgCjPovfiNDDas1u4yphB1TjJKQ9kxO5uVvj0Gxcw';

  static const _expertAvatarUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrDsz-a08QEpd4koMLdyl1i6fHeVPmmP51e5zrhM_Kl0A9RSbA6qdvRs-TN4R3F1-0ExdBACRBVJOlMLwS8Wji4FN6cYrJqHGPoxyc2Z8Inj1Pdc9XDa8zvUpZA8mAM_5jMK9YFJN9ODoJjfU2McvmgigPPAgGOqj6o71sZSLWU2dB5GbLdg12PY61fL8F7I8Omt_VHVxyHQ2DBV0Un-Mz2Q3WLzjcgMxwj8CpgKvaM3m1a8oRTr2miBUmg';

  void _goToReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AssessmentReportScreen()),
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
                            StepTabState.completed,
                            StepTabState.active,
                          ]),
                          const SizedBox(height: 12),
                          const ProgressBar(progress: 0.94, label: '94%'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Upload your scalp picture',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),
                      const SizedBox(height: 20),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.lightSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.lightOutline),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              CachedNetworkImage(
                                imageUrl: _sampleScalpUrl,
                                width: double.infinity,
                                height: 208,
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(
                                  height: 208,
                                  color: AppColors.lightSurfaceVariant,
                                  child: const Center(child: Icon(Icons.camera_alt_outlined, size: 40, color: AppColors.lightOnSurfaceVariant)),
                                ),
                                errorWidget: (_, __, ___) => Container(
                                  height: 208,
                                  color: AppColors.lightSurfaceVariant,
                                  child: const Center(child: Icon(Icons.face_retouching_natural, size: 48, color: AppColors.lightOnSurfaceVariant)),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                decoration: const BoxDecoration(
                                  color: AppColors.lightSurfaceVariant,
                                  border: Border(top: BorderSide(color: AppColors.lightOutline)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppColors.oliveBar, width: 1.5),
                                      ),
                                      child: ClipOval(
                                        child: CachedNetworkImage(
                                          imageUrl: _expertAvatarUrl,
                                          width: 32,
                                          height: 32,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, __, ___) => Container(
                                            width: 32,
                                            height: 32,
                                            color: AppColors.oliveTint,
                                            child: const Icon(Icons.person, size: 18, color: AppColors.onOliveTint),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Experts will verify',
                                      style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurface),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Try clicking a photo like the sample above',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _goToReport(context),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                                side: const BorderSide(color: AppColors.charcoal),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                backgroundColor: AppColors.lightSurface,
                              ),
                              child: Text(
                                'UPLOAD SCALP PHOTO',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.labelMd(context).copyWith(color: AppColors.lightOnSurface),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _goToReport(context),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                                backgroundColor: AppColors.charcoal,
                                foregroundColor: AppColors.onCharcoal,
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Text(
                                'TAKE A PICTURE',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.labelMd(context).copyWith(color: AppColors.onCharcoal),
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

