import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kcalm/model/Model.dart';
import 'package:kcalm/model/managers/DatabaseManager.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/objects/UserProfile.dart';
import 'package:kcalm/model/providers/ProfileProvider.dart';
import 'package:kcalm/model/providers/WeightProvider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main(){

  late DatabaseManager manager;

  // SQLite per il computer, nei test non c'è il telefono
  setUpAll((){
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  // il Model usa un db vuoto in memoria per ogni test
  setUp((){
    manager = DatabaseManager(percorso: inMemoryDatabasePath);
    Model.instance.usaDatabase(manager);
  });

  tearDown(() async{
    await manager.chiudi();
  });

  group('Weights', (){
    final profilo = UserProfile(
      sesso: Sex.uomo,
      dataNascita: DateTime(DateTime.now().year - 27, 1, 1),
      altezzaCm: 178,
      pesoKg: 74.2,
      attivita: ActivityLevel.leggermenteAttivo,
      obiettivo: Goal.dimagrire,
      pesoObiettivoKg: 70,
    );

    test('dopo l onboarding c è solo il peso iniziale', () async{
      final container = ProviderContainer.test();
      await container.read(profileProvider.notifier).impostaProfilo(profilo);

      final pesate = await container.read(weightsProvider.future);
      expect(pesate.length, 1);
      expect(pesate.first.pesoKg, 74.2);
    });

    test('aggiungi salva la pesata e aggiorna la lista', () async{
      final container = ProviderContainer.test();
      await container.read(profileProvider.notifier).impostaProfilo(profilo);
      await container.read(weightsProvider.future);

      await container.read(weightsProvider.notifier).aggiungi(73.4);

      final pesate = await container.read(weightsProvider.future);
      expect(pesate.length, 2);
      expect(pesate.last.pesoKg, 73.4);
    });

    test('aggiungi aggiorna anche il peso del profilo', () async{
      final container = ProviderContainer.test();
      await container.read(profileProvider.notifier).impostaProfilo(profilo);

      await container.read(weightsProvider.notifier).aggiungi(73.4);

      // il budget si ricalcola con il nuovo peso
      expect(container.read(profileProvider)?.pesoKg, 73.4);
    });
  });

}
