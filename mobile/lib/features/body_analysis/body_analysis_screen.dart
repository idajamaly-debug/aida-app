import 'package:flutter/material.dart';
import '../../core/i18n/app_localizations.dart';
import '../../shared/widgets/premium_card.dart';

class BodyAnalysisScreen extends StatelessWidget { const BodyAnalysisScreen({super.key}); @override Widget build(BuildContext context) { final l = AppLocalizations.of(context); return PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l.t('body_analysis')), const SizedBox(height: 8), Text(l.t('body_analysis_pending')), const SizedBox(height: 12), const Row(children: [Expanded(child: Placeholder(fallbackHeight: 90)), SizedBox(width: 8), Expanded(child: Placeholder(fallbackHeight: 90)), SizedBox(width: 8), Expanded(child: Placeholder(fallbackHeight: 90))]) ])); } }
