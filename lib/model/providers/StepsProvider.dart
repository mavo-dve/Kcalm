import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/providers/SelectedDayProvider.dart';

part 'StepsProvider.g.dart';

// passi del giorno scelto nel diario
@Riverpod(keepAlive:true)
Future<int> steps(Ref ref){
  final giorno = ref.watch(selectedDayProvider);
  return Model.instance.passiDelGiorno(giorno);
}