import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/i18n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/body_analysis/body_analysis_screen.dart';
import 'features/workout/workout_screen.dart';
import 'shared/widgets/premium_card.dart';

void main() => runApp(const FitDnaApp());

class FitDnaApp extends StatefulWidget {
  const FitDnaApp({super.key});

  @override
  State<FitDnaApp> createState() => _FitDnaAppState();
}

class _FitDnaAppState extends State<FitDnaApp> {
  Locale _locale = const Locale('en');

  void _changeLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  Widget _homePage() => FitDnaHomePage(onLocaleChanged: _changeLocale, selectedLocale: _locale);

  Route<void> _homeRoute(RouteSettings settings) {
    return MaterialPageRoute<void>(
      settings: const RouteSettings(name: '/'),
      builder: (_) => _homePage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitDNA AI Coach',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final direction = AppLocalizations.isRtl(_locale) ? TextDirection.rtl : TextDirection.ltr;
        return Directionality(textDirection: direction, child: child ?? const SizedBox.shrink());
      },
      home: _homePage(),
      onGenerateRoute: _homeRoute,
      onUnknownRoute: _homeRoute,
    );
  }
}

class FitDnaHomePage extends StatelessWidget {
  const FitDnaHomePage({super.key, required this.onLocaleChanged, required this.selectedLocale});

  final ValueChanged<Locale> onLocaleChanged;
  final Locale selectedLocale;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF05070A), Color(0xFF071427), Color(0xFF05070A)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 900;
              return ListView(
                padding: EdgeInsets.symmetric(horizontal: wide ? 72 : 20, vertical: 28),
                children: [
                  _TopBar(selectedLocale: selectedLocale, onLocaleChanged: onLocaleChanged),
                  const SizedBox(height: 56),
                  if (wide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 6, child: _HeroCopy(localizations: l)),
                        const SizedBox(width: 36),
                        const Expanded(flex: 5, child: _CoachPreviewPanel()),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _HeroCopy(localizations: l),
                        const SizedBox(height: 28),
                        const _CoachPreviewPanel(),
                      ],
                    ),
                  const SizedBox(height: 44),
                  const _FeatureGrid(),
                  const SizedBox(height: 28),
                  const BodyAnalysisScreen(),
                  const SizedBox(height: 16),
                  const WorkoutScreen(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.selectedLocale, required this.onLocaleChanged});

  final Locale selectedLocale;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.auto_awesome, color: AppTheme.gold),
        const SizedBox(width: 10),
        const Text('FitDNA AI Coach', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        const Spacer(),
        DropdownButton<Locale>(
          value: selectedLocale,
          underline: const SizedBox.shrink(),
          borderRadius: BorderRadius.circular(16),
          items: AppLocalizations.supportedLocales
              .map((locale) => DropdownMenuItem(value: locale, child: Text(locale.languageCode.toUpperCase())))
              .toList(),
          onChanged: (locale) {
            if (locale != null) onLocaleChanged(locale);
          },
        ),
      ],
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.localizations});

  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(localizations.t('hero_eyebrow'), style: const TextStyle(color: AppTheme.gold, letterSpacing: 2, fontWeight: FontWeight.w700)),
        const SizedBox(height: 18),
        Text(localizations.t('hero_title'), style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, height: .95)),
        const SizedBox(height: 20),
        Text(localizations.t('hero_subtitle'), style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70, height: 1.5)),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.bolt), label: Text(localizations.t('start_assessment'))),
            OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.play_circle_outline), label: Text(localizations.t('preview_plan'))),
          ],
        ),
      ],
    );
  }
}

class _CoachPreviewPanel extends StatelessWidget {
  const _CoachPreviewPanel();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [const Icon(Icons.psychology, color: AppTheme.gold), const SizedBox(width: 8), Text(l.t('coach_preview'), style: const TextStyle(fontWeight: FontWeight.w800))]),
          const SizedBox(height: 20),
          _Metric(label: l.t('fitness_level'), value: 'Intermediate'),
          _Metric(label: l.t('recommended_style'), value: 'Body recomposition'),
          _Metric(label: l.t('today_focus'), value: 'Chest + Shoulder + Core'),
          const Divider(height: 32),
          Text(l.t('preview_message'), style: const TextStyle(color: Colors.white70, height: 1.5)),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: Colors.white60))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.gold)),
        ],
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final features = [
      (Icons.fact_check, l.t('smart_onboarding')),
      (Icons.accessibility_new, l.t('body_analysis')),
      (Icons.fitness_center, l.t('weekly_plan')),
      (Icons.restaurant_menu, l.t('nutrition')),
      (Icons.show_chart, l.t('progress')),
      (Icons.workspace_premium, l.t('premium')),
    ];
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      children: features
          .map((feature) => SizedBox(
                width: 210,
                child: PremiumCard(
                  child: Row(children: [Icon(feature.$1, color: AppTheme.gold), const SizedBox(width: 10), Expanded(child: Text(feature.$2))]),
                ),
              ))
          .toList(),
    );
  }
}
