import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/UI/widgets/charts/WeightChart.dart';
import 'package:kcalm/UI/widgets/dialogs/WeightDialog.dart';
import 'package:kcalm/model/providers/ProfileProvider.dart';
import 'package:kcalm/model/providers/WeightProvider.dart';
import 'package:kcalm/model/support/extensions/WeightPoints.dart';

class WeightPage extends ConsumerStatefulWidget {
  const WeightPage({super.key});

  @override
  ConsumerState<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends ConsumerState<WeightPage> {

  Future<void> _nuovaPesata(double pesoAttuale) async{
    final peso = await showDialog<double>(
      context: context,
      builder: (_) => WeightDialog(pesoAttuale: pesoAttuale)
    );
    if(peso == null) return; //annullato
    await ref.read(weightsProvider.notifier).aggiungi(peso);
  }

  @override
  Widget build(BuildContext context) {
    final testi = AppLocalizations.of(context);
    final stili = Theme.of(context).textTheme;
    final colori = Theme.of(context).colorScheme;
    final date = MaterialLocalizations.of(context);
    final profilo = ref.watch(profileProvider);
    final pesate = ref.watch(weightsProvider);

    if(profilo == null){
      return const Scaffold(
        body: Center(child: CircularProgressIndicator())
      );
    }

    final mancano = (profilo.pesoKg - profilo.pesoObiettivoKg).abs();

    return Scaffold(
      appBar: AppBar(
        title: Text(testi.translate('weight')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _nuovaPesata(profilo.pesoKg),
        icon: const Icon(Icons.add),
        label: Text(testi.translate('new_weight')),
      ),
      body: pesate.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,_) => Center(child: Text(testi.translate('errore_caricamento'))),
        data: (lista){
          final recenti = lista.reversed.toList(); // quella recente in alto
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(testi.translate('current_weight'), style: stili.bodyLarge),
                      Text('${profilo.pesoKg.toStringAsFixed(1)} kg', style: stili.displaySmall?.copyWith(color: colori.primary)),
                      const SizedBox(height: 8),
                      Text(mancano < 0.1 ? testi.translate('goal_reached') : '${mancano.toStringAsFixed(1)} kg ${testi.translate('to_goal')} (${profilo.pesoObiettivoKg.toStringAsFixed(1)} kg)'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              //Grafico peso
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 20, 20, 12),
                  child: lista.ultimaPerGiorno.length < 2 ? Center(
                    child: Text(testi.translate('chart_need_more'))
                  ) : WeightChart(
                      pesate: lista.ultimaPerGiorno,
                      pesoObiettivo: profilo.pesoObiettivoKg
                  )
                ),
              ),
              const SizedBox(height: 8),
              for(var i = 0; i < recenti.length; i++)
                ListTile(
                  leading: const Icon(Icons.monitor_weight_outlined),
                  title: Text('${recenti[i].pesoKg.toStringAsFixed(1)} kg'),
                  subtitle: Text(date.formatMediumDate(recenti[i].data)),
                  trailing: i+1 < recenti.length ? Text(
                    _differenza(recenti[i].pesoKg - recenti[i+1].pesoKg),
                    style: stili.bodyMedium
                  ): null,
                ),
            ],
          );
        }
      ),
    );
  }

  //difreenza con pesata precedente: +0.5 / -0.3
  String _differenza(double delta) => delta >=0 ? '+${delta.toStringAsFixed(1)}' : delta.toStringAsFixed(1);
}
