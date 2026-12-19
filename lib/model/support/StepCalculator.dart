import 'package:kcalm/model/objects/Enums.dart';

class StepCalculator{
  StepCalculator._();

  static const coeffFalcata = 0.415; //lunghezza passo = altezza*0.415
  static const kcalPerKgKm = 0.5; // kcal nette per kg di peso e km camminato
  static const cmInUnKm = 100000;

  //passi già compresi nel fattore di attivitù del budget
  static int passiInclusi(ActivityLevel at) => switch(at){
    ActivityLevel.sedentario=>0,
    ActivityLevel.leggermenteAttivo=>5000,
    ActivityLevel.moderato=>7500,
    ActivityLevel.moltoAttivo=>10000
  };

  //passi fatti dall'ultima letteura (il sensore conta dall'accensione del telefono)
  static int passiNuovi({required int lettura, int? ultimaLettura, required bool stessoGiorno}){
    if(ultimaLettura == null || !stessoGiorno) return 0; //prima lettura giornaliera, punto di partenza
    if(lettura < ultimaLettura) return lettura; //telefono riavviato, sensore riparte da 0
    return lettura - ultimaLettura;
  }

  //kcal bruciate con i passi oltre quelli già inclusi nel budget
  static int kcalBruciate({required int passi, required double pesoKg, required double altezzaCm, required ActivityLevel attivita}){
    final extra = passi - passiInclusi(attivita);
    if(extra<=0) return 0;
    final km = extra*altezzaCm*coeffFalcata/cmInUnKm;
    return (km*pesoKg*kcalPerKgKm).round();
  }


}