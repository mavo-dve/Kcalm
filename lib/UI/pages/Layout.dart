import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kcalm/UI/pages/DiaryPage.dart';
import 'package:kcalm/UI/pages/AddFoodPage.dart';
import 'package:kcalm/UI/pages/WeightPage.dart';
import 'package:kcalm/UI/pages/ProfilePage.dart';
import 'package:kcalm/UI/behaviors/AppLocalizations.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/providers/DiaryProvider.dart';
import 'package:kcalm/model/support/MealReminders.dart';
import 'dart:async';
import 'package:kcalm/model/providers/StepsProvider.dart';

class Layout extends ConsumerStatefulWidget{
  const Layout({super.key});

  @override
  ConsumerState<Layout> createState() => _LayoutState();
}

class _LayoutState extends ConsumerState<Layout>{
  int _indice = 0;
  StreamSubscription<void>? _passi;

  @override
  void initState(){
    super.initState();
    _avviaPermessi();
  }

  //un permesso alla volta: Android non mostra due richieste insime
  Future<void> _avviaPermessi() async{
    await Model.instance.chiediPermessoNotifiche();
    final concesso = await Model.instance.chiediPermessoPassi();
    if(!concesso || !mounted) return;
    _passi = Model.instance.seguiPassi().listen(
        (_) => ref.invalidate(stepsProvider), // passi salvati: il diario si aggiona
        onError: (_) {}
    );
  }

  @override
  void dispose(){
    _passi?.cancel();
    super.dispose();
  }

  void _aggiornaPromemoria(){
    final testi = AppLocalizations.of(context);
    final titoli = {
      for(final pasto in MealReminders.orariDefault.keys) pasto:
          testi.translate('reminder_${pasto.name}')
    };
    Model.instance.aggiornaPromemoria(
        titoli,
        testi.translate('reminder_body')
    );
  }

  /// Navigation Bar
  @override
  Widget build(BuildContext context){
    final appLocalizations = AppLocalizations.of(context);

    //ogni volta che il diario cambia (anche all'avio banalmente) ricorcalolo i promemoria
    ref.listen(diaryProvider, (_, voci){
      if(voci.hasValue) _aggiornaPromemoria();
    });

    return Scaffold(
      body: IndexedStack(
        index: _indice,
        children: const [DiaryPage(), AddFoodPage(), WeightPage(), ProfilePage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i)=>setState(() => _indice = i),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: appLocalizations.translate('diary')),
          NavigationDestination(
              icon: const Icon(Icons.add_circle_outline),
              selectedIcon: const Icon(Icons.add_circle),
              label: appLocalizations.translate('add')),
          NavigationDestination(
              icon: const Icon(Icons.monitor_weight_outlined),
              selectedIcon: const Icon(Icons.monitor_weight),
              label: appLocalizations.translate('weight')),
          NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: appLocalizations.translate('profile')),
        ],
      ),
    );
  }
}