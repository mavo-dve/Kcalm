import 'package:kcalm/model/objects/WeightEntry.dart';

extension PuntiPeso on List<WeightEntry>{

  List<WeightEntry> get ultimaPerGiorno{
    final perGiorno = <DateTime, WeightEntry>{};
    for(final pesata in this){
      final giorno = DateTime(pesata.data.year, pesata.data.month, pesata.data.day);
      perGiorno[giorno]=pesata; //lista già in ordine, l'ultima sovrascrve
    }
    return perGiorno.values.toList();
  }

}