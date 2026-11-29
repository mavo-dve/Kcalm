import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/objects/WeightEntry.dart';
import 'package:kcalm/model/providers/ProfileProvider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'WeightProvider.g.dart';

@Riverpod(keepAlive: true)
class Weights extends _$Weights{

  @override
  Future<List<WeightEntry>> build() => Model.instance.pesate();

  Future<void> aggiungi(double peso) async{
    //passa da profilo, salva la pesata e aggiorna il budget
    await ref.read(profileProvider.notifier).aggiornaPeso(peso);
    ref.invalidateSelf();
    await future;
  }

}