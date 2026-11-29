import 'dart:async';
import 'package:flutter/material.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/UI/pages/ScannerPage.dart';
import 'package:kcalm/UI/widgets/sheets/FoodDetailSheet.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/objects/FoodSearchResult.dart';

class AddFoodPage extends StatefulWidget {
  final MealType? pasto; // nulla quando apro dalla scheda Aggiungi

  const AddFoodPage({
    super.key,
    this.pasto,
  });

  @override
  State<AddFoodPage> createState() => _AddFoodPageState();
}

class _AddFoodPageState extends State<AddFoodPage> {
  final _controller = TextEditingController();
  Timer? _timer;
  List<FoodSearchResult> _risultati = [];
  bool _caricamento = false;
  String? _errore;
  String? _codiceInApertura;

  void _testoCambiato(String testo){
    _timer?.cancel();
    if(testo.trim().length < 2){
      setState(() {
        _risultati = [];
        _errore = null;
      });
      return;
    }
    _timer= Timer(const Duration(milliseconds: 500),
            ()=> _cerca(testo.trim())
    );
  }

  Future<void> _cerca(String testo) async{
    setState(() {
      _caricamento = true;
      _errore = null;
    });
    try{
      final trovate = await Model.instance.cercaAlimenti(testo);
      if(!mounted || testo != _controller.text.trim()) return;

      setState(() => _risultati = trovate);
    }catch(e){
      if(!mounted) return;
      setState(() => _errore = 'errore_ricerca');
    }finally{
      if(mounted) setState(()=> _caricamento=false);
    }
  }

  Future<Food?> _leggiAlimento(String codice) async{
    try{
      return await Model.instance.foodDaBarCode(codice);
    }catch(e){
      return null; // senza rete da prodotto non disponobile
    }
  }

  Future<void> _apriAlimento(String codice) async{
    final testi = AppLocalizations.of(context);
    final messaggi = ScaffoldMessenger.of(context);

    setState(()=> _codiceInApertura = codice);
    final alimento = await _leggiAlimento(codice);
    if(!mounted) return;
    setState(()=> _codiceInApertura = null);

    if(alimento == null){
      messaggi.showSnackBar(SnackBar(
        content: Text(testi.translate('no_nutrients')),
      ));
      return;
    }

    final aggiunto = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true, //foglio slae sopra la testiera
        showDragHandle: true,
        builder: (_) => FoodDetailSheet(
            alimento: alimento,
            pastoIniziale: widget.pasto ?? MealType.daOrario(DateTime.now())
        )
    );
    if(aggiunto == true){
      messaggi.showSnackBar(SnackBar(
          content: Text(testi.translate('food_added'))
      ));
      if (widget.pasto != null && mounted) Navigator.pop(context);
    }
  }

  Future<void> _scansiona() async{
    final codice = await Navigator.push<String>(
        context,
        MaterialPageRoute(builder: (_) => const ScannerPage())
    );
    if(codice == null || !mounted) return; //utente tornato indietro senza leggere nulla
    await _apriAlimento(codice);
  }

  @override
  void dispose(){
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final testi = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pasto == null ? testi.translate('add') : '${testi.translate('add')} · ${testi.translate('meal_${widget.pasto!.name}')}'),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: SearchBar(
                controller: _controller,
                hintText: testi.translate('search_food'),
                leading: const Icon(Icons.search),
                autoFocus: widget.pasto != null,
                onChanged: _testoCambiato,
                trailing: [ //pulsante per scansionare
                  IconButton(
                    icon: const Icon(Icons.qr_code_scanner),
                    tooltip: testi.translate('scan_barcode'),
                    onPressed: _scansiona,
                  ),
                ],
              ),
            )
        ),
      ),
      body: _corpo(testi),
    );
  }

  Widget _corpo(AppLocalizations testi){
    if(_caricamento){
      return const Center(child: CircularProgressIndicator());
    }
    if(_errore != null){
      return Center(child: Text(testi.translate(_errore!)));
    }
    if(_risultati.isEmpty){
      final chiave = _controller.text.trim().length<2 ? 'search_hint':'no_results';
      return Center(child: Text(testi.translate(chiave)));
    }
    return ListView.builder(
      itemCount: _risultati.length,
      itemBuilder: (context, i){
        final risultato = _risultati[i];
        return ListTile(
          title: Text(risultato.nome.isEmpty ? '-' : risultato.nome),
          subtitle: risultato.marca == null ? null : Text(risultato.marca!),
          trailing: _codiceInApertura == risultato.codiceBarre ? const SizedBox(
            width: 20,
            height:20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ) : const Icon(Icons.chevron_right),
          onTap: _codiceInApertura == null ? () => _apriAlimento(risultato.codiceBarre) : null, // foodDaBarCode + foglio grammi
        );
      }
    );
  }

}
