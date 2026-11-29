import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/objects/Enums.dart';

void main(){

  group('MealType daOrario', (){
    // stesso giorno, cambia solo l'ora
    DateTime alle(int ora, [int minuti = 0]) => DateTime(2026, 11, 29, ora, minuti);

    test('mattina -> colazione', (){
      expect(MealType.daOrario(alle(5)), MealType.colazione);
      expect(MealType.daOrario(alle(8, 30)), MealType.colazione);
      expect(MealType.daOrario(alle(10, 59)), MealType.colazione);
    });

    test('dalle 11 alle 15 -> pranzo', (){
      expect(MealType.daOrario(alle(11)), MealType.pranzo);
      expect(MealType.daOrario(alle(13, 15)), MealType.pranzo);
      expect(MealType.daOrario(alle(14, 59)), MealType.pranzo);
    });

    test('dalle 18 alle 22 -> cena', (){
      expect(MealType.daOrario(alle(18)), MealType.cena);
      expect(MealType.daOrario(alle(20, 30)), MealType.cena);
      expect(MealType.daOrario(alle(21, 59)), MealType.cena);
    });

    test('pomeriggio e notte -> spuntino', (){
      expect(MealType.daOrario(alle(15)), MealType.spuntino);
      expect(MealType.daOrario(alle(17, 59)), MealType.spuntino);
      expect(MealType.daOrario(alle(22)), MealType.spuntino);
      expect(MealType.daOrario(alle(0)), MealType.spuntino);
      expect(MealType.daOrario(alle(4, 59)), MealType.spuntino);
    });
  });

}
