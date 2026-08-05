import 'package:flutter/material.dart';
import '../../core/i18n/app_localizations.dart';
import '../../shared/widgets/premium_card.dart';

class WorkoutScreen extends StatelessWidget { const WorkoutScreen({super.key}); @override Widget build(BuildContext context) { final l = AppLocalizations.of(context); return PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l.t('weekly_plan')), const ListTile(title: Text('Day 1: Chest + Shoulder + Core'), subtitle: Text('Dumbbell Press • 3 x 8-12 • 90s rest'))])); } }
