import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/objects/Enums.dart';

//promemoria da programmare
class Promemoria{
  final int id;
  final MealType pasto;
  final DateTime quando;

  const Promemoria({
    required this.id,
    required this.pasto,
    required this.quando
  });
}

//calcola quando ricordare i pasti in base alle abitudini dell'utente
class MealReminders{
  MealReminders._();

  static const giorniIndietro=14; //quanti g guardo indietro
  static const giorniAvanti=7; // quanti g programmo in avanti
  static const minimoVoci=3; // sotto questo numero uso orario fisso
  static const ridardoMinuti=30; //avviso mezz'ora dopo il solit o orario

  //orari fissi in nìminuti dalla mezzanotte (no spuntino)
  static const orariDefault={
    MealType.colazione: 8 * 60,
    MealType.pranzo: 13 * 60,
    MealType.cena: 20 * 60
  };

  //minuti dalla mezzanotte in cui avvisare per quel pasto
  static int minutiPromemoria(MealType pasto, List<DiaryEntry> storico){
    final minuti=storico.where(
        (v) => v.pasto == pasto).map(
          (v) => v.registrato.hour * 60 + v.registrato.minute
    ).toList();
    final base=minuti.length<minimoVoci
        ? orariDefault[pasto]! : minuti.reduce(
          (a,b) => a+b) ~/ minuti.length;
    return base + ridardoMinuti;
  }

  //promemoria dei prox giorni, salta quelli passati e i pasti già registrati
  static List<Promemoria> prossimi(DateTime adesso, List<DiaryEntry> storico){
    final oggi=DateTime(adesso.year, adesso.month, adesso.day);
    final registratiOggi=storico.where(
        (v) => v.giorno == oggi
    ).map(
        (v) => v.pasto).toSet();
    final risultato = <Promemoria>[];
    for(final pasto in orariDefault.keys){
      final minuti=minutiPromemoria(pasto, storico);
      for(var g=0; g<giorniAvanti; g++){
        final quando=DateTime(oggi.year, oggi.month, oggi.day + g, minuti ~/ 60, minuti % 60);
        if(!quando.isAfter(adesso)) continue; //orario già passato
        if(g==0 && registratiOggi.contains(pasto)) continue; //già registrato oggi
        risultato.add(Promemoria(id: pasto.index*10+g, pasto: pasto, quando: quando));
      }
    }
    return risultato;
  }

}