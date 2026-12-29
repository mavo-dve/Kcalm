import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/providers/DiaryProvider.dart';
import 'package:kcalm/model/providers/SelectedDayProvider.dart';

class FoodDetailSheet extends ConsumerStatefulWidget {
    final Food alimento;
    final MealType pastoIniziale;

    const FoodDetailSheet({
      super.key,
      required this.alimento,
      required this.pastoIniziale
    });

    @override
    ConsumerState<FoodDetailSheet> createState() => _FoodDetailSheetState();
}

class _FoodDetailSheetState extends ConsumerState<FoodDetailSheet> {
  final _grammi = TextEditingController(text:'100');
  late MealType _pasto;
  bool _salvataggio = false;

  @override
  void initState(){
    super.initState();
    _pasto = widget.pastoIniziale;
  }

  @override
  void dispose(){
    _grammi.dispose();
    super.dispose();
  }

  // null se il testo non è una qta valida
  double? get _quantita{
    final valore = double.tryParse(_grammi.text.replaceAll(',', '.'));
    if(valore == null || valore <= 0 || valore > 5000) return null;
    return valore;
  }

  Future<void> _aggiungi() async{
    final quantita = _quantita;
    if(quantita == null) return;
    setState(() => _salvataggio=true);

    //giorno scelto nel diario + ora attule
    final giorno = ref.read(selectedDayProvider);
    final adesso = DateTime.now();
    final momento = DateTime(giorno.year, giorno.month, giorno.day, adesso.hour, adesso.minute);

    try{
      final voce = DiaryEntry.daAlimento(
          alimento: widget.alimento,
          pasto: _pasto,
          quantita: quantita,
          momento: momento
      );
      await ref.read(diaryProvider.notifier).aggiungiVoce(voce);
      if(!mounted) return;
      Navigator.pop(context, true);
    }catch(e){
      if(mounted) setState(() => _salvataggio = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final testi = AppLocalizations.of(context);
    final stili = Theme.of(context).textTheme;
    final colori = Theme.of(context).colorScheme;
    final alimento = widget.alimento;
    final quantita = _quantita;
    final unita = alimento.unita.name;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(alimento.nome, style: stili.titleLarge),
          if(alimento.marca != null)
            Text(alimento.marca!, style: stili.bodyMedium?.copyWith(color: colori.onSurfaceVariant)),
          Text('${alimento.kcal100.round()} kcal/100 $unita', style: stili.bodySmall),
          const SizedBox(height: 16),

          Wrap(
            spacing: 8,
            children: [
              for(final meal in MealType.values)
                ChoiceChip(
                    label: Text(testi.translate('meal_${meal.name}')),
                    selected: _pasto == meal,
                    onSelected: (_) => setState(
                        () => _pasto = meal
                    ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          TextField(
            controller: _grammi,
            keyboardType: const TextInputType.numberWithOptions(decimal:true),
            decoration: InputDecoration(
              labelText: testi.translate('quantity'),
              suffixText: unita,
              border: const OutlineInputBorder(),
              errorText: _grammi.text.isNotEmpty && quantita == null ? testi.translate('errore_quantita'):null,
            ),
            onChanged: (_) => setState(() {}), // ricalcola le kcal mentre scrive
          ),
          const SizedBox(height: 16),

          Text(
            quantita == null ? '- kcal' : '${alimento.kcalPer(quantita).round()} kcal',
            style: stili.headlineMedium?.copyWith(color: colori.primary),
            textAlign: TextAlign.center,
          ),
          if(quantita != null)
            Text(
                '${testi.translate('carbs')} ${alimento.carboidratiPer(quantita).toStringAsFixed(1)} g · '
                    '${testi.translate('protein')} ${alimento.proteinePer(quantita).toStringAsFixed(1)} g · '
                    '${testi.translate('fat')} ${alimento.grassiPer(quantita).toStringAsFixed(1)} g',
              style: stili.bodySmall,
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: 24),

          FilledButton(
            onPressed: quantita == null || _salvataggio ? null : _aggiungi,
            child: _salvataggio ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(testi.translate('add_to_diary'))
          ),
        ],

      )
    );


  }
}
