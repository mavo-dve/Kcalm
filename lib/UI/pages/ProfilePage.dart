import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/UI/widgets/cards/GoalCard.dart';
import 'package:kcalm/UI/widgets/dialogs/WeightDialog.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/providers/ProfileProvider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _cambiaPesoObiettivo(BuildContext context, WidgetRef ref, double attuale) async{
    final testi = AppLocalizations.of(context);
    final nuovo = await showDialog<double>(
      context: context,
      builder: (_) => WeightDialog(pesoAttuale: attuale, titolo: testi.translate('goal_weight_title')),
    );
    if(nuovo == null) return; // annullato
    await ref.read(profileProvider.notifier).aggiornaPesoObiettivo(nuovo);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final testi = AppLocalizations.of(context);
    final stili = Theme.of(context).textTheme;
    final colori = Theme.of(context).colorScheme;
    final profilo = ref.watch(profileProvider);

    if(profilo == null){
      return const Scaffold(
          body: Center(child: CircularProgressIndicator())
      );
    }

    final notifier = ref.read(profileProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(testi.translate('profile')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          //Budget e dati personali
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(testi.translate('daily_budget'), style: stili.bodyLarge),
                  Text('${profilo.budgetGiornaliero} kcal', style: stili.displaySmall?.copyWith(color: colori.primary)),
                  const SizedBox(height: 8),
                  Text(
                    '${testi.translate('sex_${profilo.sesso.name}')} · ${profilo.eta} ${testi.translate('years')} · ${profilo.altezzaCm.round()} cm',
                    style: stili.bodyMedium?.copyWith(color: colori.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          //Obiettivo
          Text(testi.translate('your_goal'), style: stili.titleMedium),
          const SizedBox(height: 12),
          GoalCard(
            icona: Icons.trending_down,
            titolo: testi.translate('goal_lose'),
            descrizione: testi.translate('goal_lose_desc'),
            selezionata: profilo.obiettivo == Goal.dimagrire,
            onTap: () => notifier.aggiornaObiettivo(Goal.dimagrire),
          ),
          const SizedBox(height: 12),
          GoalCard(
            icona: Icons.trending_flat,
            titolo: testi.translate('goal_keep'),
            descrizione: testi.translate('goal_keep_desc'),
            selezionata: profilo.obiettivo == Goal.mantenere,
            onTap: () => notifier.aggiornaObiettivo(Goal.mantenere),
          ),
          const SizedBox(height: 12),
          GoalCard(
            icona: Icons.trending_up,
            titolo: testi.translate('goal_gain'),
            descrizione: testi.translate('goal_gain_desc'),
            selezionata: profilo.obiettivo == Goal.aumentare,
            onTap: () => notifier.aggiornaObiettivo(Goal.aumentare),
          ),
          const SizedBox(height: 24),

          //Livello di attività
          Text(testi.translate('activity_level'), style: stili.titleMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ActivityLevel.values.map(
                    (a) => ChoiceChip(
                  label: Text(testi.translate('activity_${a.name}')),
                  selected: profilo.attivita == a,
                  onSelected: (_) => notifier.aggiornaAttivita(a),
                )
            ).toList(),
          ),
          const SizedBox(height: 24),

          //Peso obiettivo
          Card(
            child: ListTile(
              leading: const Icon(Icons.flag_outlined),
              title: Text(testi.translate('goal_weight_title')),
              trailing: Text('${profilo.pesoObiettivoKg.toStringAsFixed(1)} kg', style: stili.titleMedium),
              onTap: () => _cambiaPesoObiettivo(context, ref, profilo.pesoObiettivoKg),
            ),
          ),
        ],
      ),
    );
  }
}