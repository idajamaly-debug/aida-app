import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class PremiumCard extends StatelessWidget {
  const PremiumCard({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), gradient: const LinearGradient(colors: [Color(0xFF101723), Color(0xFF071427)]), border: Border.all(color: AppTheme.gold.withOpacity(.35))),
        child: child,
      );
}
