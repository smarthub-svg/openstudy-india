import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Set<int> _completedGoals = <int>{};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final subjects = <({String title, IconData icon})>[
      (title: l10n.mathematics, icon: Icons.calculate_outlined),
      (title: l10n.reasoning, icon: Icons.psychology_outlined),
      (title: l10n.history, icon: Icons.account_balance_outlined),
      (title: l10n.artCulture, icon: Icons.palette_outlined),
      (title: l10n.geography, icon: Icons.public_outlined),
      (title: l10n.polity, icon: Icons.gavel_outlined),
      (title: l10n.economics, icon: Icons.currency_rupee_outlined),
      (title: l10n.physics, icon: Icons.science_outlined),
      (title: l10n.chemistry, icon: Icons.biotech_outlined),
      (title: l10n.biology, icon: Icons.eco_outlined),
      (title: l10n.generalScience, icon: Icons.science),
      (title: l10n.generalKnowledge, icon: Icons.lightbulb_outline),
      (title: l10n.currentAffairs, icon: Icons.newspaper_outlined),
      (title: l10n.englishSubject, icon: Icons.translate_outlined),
      (title: l10n.hindiSubject, icon: Icons.translate),
      (title: l10n.computerKnowledge, icon: Icons.computer_outlined),
      (title: l10n.haryanaKnowledge, icon: Icons.location_on_outlined),
      (title: l10n.environmentalStudies, icon: Icons.forest_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appName)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(l10n.welcome, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(l10n.tagline, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Icon(Icons.offline_pin_outlined, size: 30),
                  const SizedBox(width: 14),
                  Expanded(child: Text(l10n.offlineReady)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book_outlined),
              title: Text(l10n.studyNotes),
              subtitle: Text(l10n.notesIntro),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go('/notes'),
            ),
          ),
          const SizedBox(height: 12),
          Text(l10n.subjects, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 720
                  ? 4
                  : constraints.maxWidth > 440
                      ? 3
                      : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: subjects.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.4,
                ),
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => context.go('/notes'),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              subject.icon,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              subject.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 20),
          Text(l10n.dailyGoals, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (var index = 0; index < 3; index++)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _completedGoals.contains(index),
              title: Text(switch (index) {
                0 => l10n.studyNotes,
                1 => l10n.practiceTitle,
                _ => l10n.flashcards,
              }),
              onChanged: (value) => setState(() {
                if (value ?? false) {
                  _completedGoals.add(index);
                } else {
                  _completedGoals.remove(index);
                }
              }),
            ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.quiz_outlined),
              title: Text(l10n.practiceTitle),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => context.go('/practice'),
            ),
          ),
        ],
      ),
    );
  }
}
