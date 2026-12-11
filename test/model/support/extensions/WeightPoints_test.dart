import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/objects/WeightEntry.dart';
import 'package:kcalm/model/support/extensions/WeightPoints.dart';

void main(){

  group('PuntiPeso ultimaPerGiorno', (){
    // date fisse: il test dà sempre lo stesso risultato
    final lunedi = DateTime(2026, 12, 7);
    final martedi = DateTime(2026, 12, 8);
    final venerdi = DateTime(2026, 12, 11);

    test('un giorno con due pesate tiene solo l ultima', (){
      final pesate = [
        WeightEntry(pesoKg: 74.2, data: lunedi),
        WeightEntry(pesoKg: 73.9, data: lunedi),
      ];

      final punti = pesate.ultimaPerGiorno;
      expect(punti.length, 1);
      expect(punti.first.pesoKg, 73.9);
    });

    test('giorni diversi restano tutti, in ordine', (){
      final pesate = [
        WeightEntry(pesoKg: 74.2, data: lunedi),
        WeightEntry(pesoKg: 73.8, data: martedi),
        WeightEntry(pesoKg: 73.1, data: venerdi),
      ];

      expect(pesate.ultimaPerGiorno.map((p) => p.pesoKg).toList(), [74.2, 73.8, 73.1]);
    });

    test('lo stesso giorno a orari diversi conta come un giorno', (){
      final pesate = [
        WeightEntry(pesoKg: 74.0, data: DateTime(2026, 12, 7, 7, 30)),
        WeightEntry(pesoKg: 74.6, data: DateTime(2026, 12, 7, 21)),
        WeightEntry(pesoKg: 73.8, data: martedi),
      ];

      final punti = pesate.ultimaPerGiorno;
      expect(punti.length, 2);
      expect(punti.first.pesoKg, 74.6);
    });

    test('nessuna pesata -> lista vuota', (){
      expect(<WeightEntry>[].ultimaPerGiorno, isEmpty);
    });
  });

}
