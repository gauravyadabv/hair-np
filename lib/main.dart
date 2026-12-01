import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/screen_01_home.dart';

void main() {
  runApp(const TrayaApp());
}

class TrayaApp extends StatelessWidget {
  const TrayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traya Hair Test',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: const MobileViewportWrapper(child: HomeScreen()),
      builder: (context, child) {
        return MobileViewportWrapper(child: child ?? const SizedBox.shrink());
      },
    );
  }
}

/// Constrains desktop/web viewports to a crisp 430px mobile frame, while using full width on phones.
class MobileViewportWrapper extends StatelessWidget {
  final Widget child;

  const MobileViewportWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width <= 480) return child;
    return Container(
      color: const Color(0xFFECEFF1),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

