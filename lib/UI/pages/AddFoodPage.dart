import 'dart:async';
import 'package:flutter/material.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/objects/FoodSearchResult.dart';

class AddFoodPage extends StatefulWidget {
  const AddFoodPage({super.key});

  @override
  State<AddFoodPage> createState() => _AddFoodPageState();
}

class _AddFoodPageState extends State<AddFoodPage> {
  final _controller = TextEditingController();
  Timer? _timer;
  List<FoodSearchResult> _risultati = [];
  bool _caricamento = false;
  String? _errore;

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
        title: Text(testi.translate('add')),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: SearchBar(
                controller: _controller,
                hintText: testi.translate('search_food'),
                leading: const Icon(Icons.search),
                onChanged: _testoCambiato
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
          trailing: const Icon(Icons.chevron_right),
          onTap: () {}, // foodDaBarCode + foglio grammi
        );
      }
    );
  }

}
