import 'package:flutter/material.dart';
import '../../core/i18n/app_localizations.dart';
import '../../shared/widgets/premium_card.dart';

class OnboardingScreen extends StatefulWidget { const OnboardingScreen({super.key}); @override State<OnboardingScreen> createState() => _OnboardingScreenState(); }
class _OnboardingScreenState extends State<OnboardingScreen> {
  int step = 0;
  final goals = ['Weight loss', 'Muscle building', 'Body shaping', 'Strength improvement', 'Flexibility', 'Athletic performance'];
  @override Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(appBar: AppBar(title: Text(l.t('app_title'))), body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(l.t('onboarding_title'), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      PremiumCard(child: step == 0 ? _languageStep(l) : _goalStep(l)),
      const Spacer(),
      ElevatedButton(onPressed: () => setState(() => step = (step + 1).clamp(0, 1)), child: Text(l.t('continue'))),
    ])));
  }
  Widget _languageStep(AppLocalizations l) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l.t('select_language')), const SizedBox(height: 12), Wrap(spacing: 8, children: AppLocalizations.supportedLocales.map((e) => Chip(label: Text(e.languageCode.toUpperCase()))).toList())]);
  Widget _goalStep(AppLocalizations l) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l.t('choose_goal')), const SizedBox(height: 12), ...goals.map((g) => RadioListTile<String>(value: g, groupValue: goals.first, onChanged: (_) {}, title: Text(g)))]);
}
