import 'package:flutter/material.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/model/support/Constants.dart';

class WeightDialog extends StatefulWidget {
  final double pesoAttuale;
  final String? titolo;

  const WeightDialog({
    super.key,
    required this.pesoAttuale,
    this.titolo
  });

  @override
  State<WeightDialog> createState() => _WeightDialogState();
}

class _WeightDialogState extends State<WeightDialog> {
  late final TextEditingController _peso;

  @override
  void initState(){
    super.initState();
    _peso = TextEditingController(
      text: widget.pesoAttuale.toStringAsFixed(1)
    );
  }

  @override
  void dispose(){
    _peso.dispose();
    super.dispose();
  }

  double? get _valore{
    final valore = double.tryParse(_peso.text.replaceAll(',', '.'));
    if(valore == null || valore < LimitiProfilo.pesoMin || valore > LimitiProfilo.pesoMax) return null;
    return valore;
  }

  @override
  Widget build(BuildContext context) {
    final testi = AppLocalizations.of(context);
    final valore = _valore;

    return AlertDialog(
      title: Text(widget.titolo ?? testi.translate('new_weight')),
      content: TextField(
        controller: _peso,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal:true),
        decoration: InputDecoration(
          suffixText: 'kg',
          border: const OutlineInputBorder(),
          errorText: _peso.text.isNotEmpty && valore == null ? testi.translate('errore_peso') : null,
        ),
        onChanged: (_) => setState(() {}),
      ),
      actions: [
        TextButton(
          onPressed: ()=> Navigator.pop(context),
          child: Text(testi.translate('cancel')),
        ),
        FilledButton(
          onPressed: valore == null ? null : () => Navigator.pop(context, valore),
          child: Text(testi.translate('save'))
        ),
      ],
    );
  }
}
