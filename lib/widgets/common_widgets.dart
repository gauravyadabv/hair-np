import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrayaHeader extends StatelessWidget {
  const TrayaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.charcoal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Traya.',
            style: AppTextStyles.headlineLg(context).copyWith(
              color: AppColors.onCharcoal,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'This hair test is co-created with experts',
            style: AppTextStyles.bodySm(context).copyWith(
              color: AppColors.onCharcoal,
            ),
          ),
        ],
      ),
    );
  }
}

enum StepTabState { inactive, active, completed }

class StepTabs extends StatelessWidget {
  final List<StepTabState> states;

  const StepTabs({super.key, required this.states});

  static const labels = ['About You', 'Hair Health', 'Internal Health', 'Scalp Assessment'];

  Color _bg(StepTabState s) {
    switch (s) {
      case StepTabState.active:
        return AppColors.oliveBar;
      case StepTabState.completed:
        return AppColors.oliveTint;
      case StepTabState.inactive:
        return AppColors.stepInactive;
    }
  }

  Color _fg(StepTabState s) {
    switch (s) {
      case StepTabState.active:
        return AppColors.onOliveBar;
      case StepTabState.completed:
        return AppColors.onOliveTint;
      case StepTabState.inactive:
        return AppColors.onStepInactive;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(4, (i) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: _bg(states[i]),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              labels[i],
              style: AppTextStyles.labelSm(context).copyWith(color: _fg(states[i])),
            ),
          ),
        );
      }),
    );
  }
}

class ProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String label;

  const ProgressBar({super.key, required this.progress, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              label,
              style: AppTextStyles.monoSm(context).copyWith(
                color: AppColors.lightOnSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: AppColors.stepInactive,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.oliveBar),
          ),
        ),
      ],
    );
  }
}

class RadioListOption extends StatelessWidget {
  final String label;
  final String? subLabel;
  final VoidCallback onTap;
  final bool isSelected;
  final Widget? trailing;

  const RadioListOption({
    super.key,
    required this.label,
    this.subLabel,
    required this.onTap,
    this.isSelected = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.lightOutline)),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.oliveBar : AppColors.lightOnSurfaceVariant,
                  width: isSelected ? 5 : 1.5,
                ),
                color: isSelected ? AppColors.lightSurface : Colors.transparent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTextStyles.bodyLg(context).copyWith(color: AppColors.lightOnSurface)),
                  if (subLabel != null) ...[
                    const SizedBox(height: 4),
                    Text(subLabel!, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class CardRadioOption extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isSelected;
  final Widget? leading;

  const CardRadioOption({
    super.key,
    required this.label,
    required this.onTap,
    this.isSelected = false,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.lightSurfaceVariant,
          border: Border.all(
            color: isSelected ? AppColors.oliveBar : AppColors.lightOutline,
            width: isSelected ? 2 : 1,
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
                  color: isSelected ? AppColors.oliveBar : AppColors.lightOnSurfaceVariant,
                  width: isSelected ? 5 : 1.5,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurface)),
            ),
            if (leading != null) leading!,
          ],
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool enabled;
  final bool showArrow;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          color: enabled ? AppColors.charcoal : AppColors.charcoalMuted,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label.toUpperCase(),
              style: AppTextStyles.labelLg(context).copyWith(
                color: enabled ? AppColors.onCharcoal : AppColors.onCharcoalMuted,
              ),
            ),
            if (showArrow) ...[
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: enabled ? AppColors.onCharcoal : AppColors.onCharcoalMuted, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}

class BackIconButton extends StatelessWidget {
  final VoidCallback onTap;

  const BackIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.transparent,
        ),
        child: const Icon(Icons.arrow_back, color: AppColors.lightOnSurface, size: 22),
      ),
    );
  }
}

class CloseIconButton extends StatelessWidget {
  final VoidCallback onTap;

  const CloseIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: const Icon(Icons.close, color: AppColors.lightOnSurface, size: 22),
      ),
    );
  }
}

