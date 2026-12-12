import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/support/MealReminders.dart';

void main(){

  // penne: valori per 100 g
  const penne = Food(nome: 'Penne rigate', kcal100: 359, carboidrati100: 71, proteine100: 12.5, grassi100: 2);

  DiaryEntry voce(MealType pasto, DateTime momento) =>
      DiaryEntry.daAlimento(alimento: penne, pasto: pasto, quantita: 100, momento: momento);

  group('MealReminders minutiPromemoria', (){

    test('con meno di 3 voci uso l orario fisso + 30 min', (){
      final storico = [
        voce(MealType.pranzo, DateTime(2026, 12, 1, 12, 0)),
        voce(MealType.pranzo, DateTime(2026, 12, 2, 12, 0)),
      ];

      expect(MealReminders.minutiPromemoria(MealType.pranzo, storico), 13 * 60 + 30);
    });

    test('con almeno 3 voci uso la media + 30 min', (){
      // media 12:30 -> promemoria alle 13:00
      final storico = [
        voce(MealType.pranzo, DateTime(2026, 12, 1, 12, 0)),
        voce(MealType.pranzo, DateTime(2026, 12, 2, 12, 30)),
        voce(MealType.pranzo, DateTime(2026, 12, 3, 13, 0)),
      ];

      expect(MealReminders.minutiPromemoria(MealType.pranzo, storico), 13 * 60);
    });

    test('conta solo le voci di quel pasto', (){
      final storico = [
        voce(MealType.cena, DateTime(2026, 12, 1, 21, 0)),
        voce(MealType.cena, DateTime(2026, 12, 2, 21, 0)),
        voce(MealType.cena, DateTime(2026, 12, 3, 21, 0)),
      ];

      expect(MealReminders.minutiPromemoria(MealType.cena, storico), 21 * 60 + 30);
      expect(MealReminders.minutiPromemoria(MealType.pranzo, storico), 13 * 60 + 30);
    });
  });

  group('MealReminders prossimi', (){

    test('di mattina presto senza storico: 3 pasti x 7 giorni', (){
      final lista = MealReminders.prossimi(DateTime(2026, 12, 7, 7, 0), []);

      expect(lista.length, 21);
      final colazione = lista.firstWhere((p) => p.id == 0);
      expect(colazione.pasto, MealType.colazione);
      expect(colazione.quando, DateTime(2026, 12, 7, 8, 30));
    });

    test('gli orari già passati di oggi vengono saltati', (){
      final lista = MealReminders.prossimi(DateTime(2026, 12, 7, 14, 0), []);
      final id = lista.map((p) => p.id).toSet();

      expect(lista.length, 19);
      expect(id.contains(0), isFalse);  // colazione di oggi (8:30)
      expect(id.contains(10), isFalse); // pranzo di oggi (13:30)
      expect(id.contains(20), isTrue);  // cena di oggi (20:30)
    });

    test('un pasto già registrato oggi non viene ricordato oggi ma domani sì', (){
      final adesso = DateTime(2026, 12, 7, 12, 0);
      final storico = [voce(MealType.pranzo, DateTime(2026, 12, 7, 11, 45))];

      final id = MealReminders.prossimi(adesso, storico).map((p) => p.id).toSet();

      expect(id.contains(10), isFalse);
      expect(id.contains(11), isTrue);
    });

    test('id = pasto*10 + giorno, anche a cavallo del mese', (){
      final lista = MealReminders.prossimi(DateTime(2026, 12, 30, 7, 0), []);
      final ultimaCena = lista.firstWhere((p) => p.id == 26);

      expect(ultimaCena.pasto, MealType.cena);
      expect(ultimaCena.quando, DateTime(2027, 1, 5, 20, 30));
    });
  });
}
