import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/i18n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/body_analysis/body_analysis_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/workout/workout_screen.dart';

void main() => runApp(const FitDnaApp());

class FitDnaApp extends StatelessWidget { const FitDnaApp({super.key}); @override Widget build(BuildContext context) => MaterialApp(
  title: 'FitDNA AI Coach', theme: AppTheme.dark(), supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: const [AppLocalizationsDelegate(), GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate], home: const Directionality(textDirection: TextDirection.ltr, child: HomeScreen())); }

class HomeScreen extends StatelessWidget { const HomeScreen({super.key}); @override Widget build(BuildContext context) { final l = AppLocalizations.of(context); return Scaffold(body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [Text(l.t('app_title'), style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 16), const OnboardingScreen(), const SizedBox(height: 16), const BodyAnalysisScreen(), const SizedBox(height: 16), const WorkoutScreen()])), bottomNavigationBar: NavigationBar(destinations: [NavigationDestination(icon: const Icon(Icons.fitness_center), label: l.t('workouts')), NavigationDestination(icon: const Icon(Icons.restaurant), label: l.t('nutrition')), NavigationDestination(icon: const Icon(Icons.show_chart), label: l.t('progress')), NavigationDestination(icon: const Icon(Icons.workspace_premium), label: l.t('premium'))])); } }
