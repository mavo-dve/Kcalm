import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/providers/SelectedDayProvider.dart';

part 'DiaryProvider.g.dart';

@Riverpod(keepAlive: true)
class Diary extends _$Diary{

  @override
  Future<List<DiaryEntry>> build(){
    final giorno = ref.watch(selectedDayProvider);
    return Model.instance.vociDelGiorno(giorno);
  }

  Future<void> aggiungiVoce(DiaryEntry voce) async{
    await Model.instance.aggiungiVoce(voce);
    ref.invalidateSelf();
    await future;
  }

  Future<void> eliminaVoce(DiaryEntry voce) async{
    final id=voce.id;
    if(id==null) return;
    //tolgo la voce dallo stato, sparisce subito dalla lista
    final attuali = state.value ?? [];
    state=AsyncData(attuali.where((v) => v.id != id).toList());
    await Model.instance.eliminaVoce(id);
  }

}