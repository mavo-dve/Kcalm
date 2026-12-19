import 'package:kcalm/model/objects/DiaryEntry.dart';
import 'package:kcalm/model/objects/UserProfile.dart';
import 'package:kcalm/model/managers/DatabaseManager.dart';
import 'package:kcalm/model/managers/RestManager.dart';
import 'package:kcalm/model/objects/Food.dart';
import 'package:kcalm/model/objects/FoodSearchResult.dart';
import 'package:kcalm/model/objects/WeightEntry.dart';
import 'package:kcalm/model/managers/NotificationManager.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/support/MealReminders.dart';
import 'package:kcalm/model/managers/StepManager.dart';
import 'package:kcalm/model/support/StepCalculator.dart';

class Model{ //SINGLETON
  Model._();

  static final Model instance = Model._();

  DatabaseManager _databaseManager = DatabaseManager();
  RestManager _restManager = RestManager();
  final NotificationManager _notificationManager= NotificationManager();
  final StepManager _stepManager = StepManager();

  //nei test uso un db in memoria
  void usaDatabase(DatabaseManager databaseManager){
    _databaseManager = databaseManager;
  }

  //uso sempre nei test
  void usaRest(RestManager restManger){
    _restManager=restManger;
  }

  Future<void> creaProfilo(UserProfile profilo) => _databaseManager.creaProfilo(profilo);
  Future<UserProfile?> caricaProfilo() => _databaseManager.caricaProfilo();
  Future<void> aggiungiPesata(double peso) => _databaseManager.aggiungiPesata(peso);
  Future<void> aggiornaProfilo(UserProfile profilo) => _databaseManager.aggiornaProfilo(profilo);
  Future<int> aggiungiVoce(DiaryEntry voce) => _databaseManager.aggiungiVoce(voce);
  Future<List<DiaryEntry>> vociDelGiorno(DateTime giorno) => _databaseManager.vociDelGiorno(giorno);
  Future<List<FoodSearchResult>> cercaAlimenti(String testo) => _restManager.cercaAlimenti(testo);
  Future<Food?> foodDaBarCode(String barcode) => _restManager.foodDaBarCode(barcode);
  Future<List<WeightEntry>> pesate() => _databaseManager.pesate();
  Future<void> eliminaVoce(int id) => _databaseManager.eliminaVoce(id);
  Future<List<DiaryEntry>> vociDal(DateTime inizio) => _databaseManager.vociDal(inizio);
  Future<void> inizializzaNotifiche() => _notificationManager.inizializza();
  Future<bool> chiediPermessoNotifiche() => _notificationManager.chiediPermesso();
  Future<int> passiDelGiorno(DateTime giorno) => _databaseManager.passiDelGiorno(giorno);
  Future<bool> chiediPermessoPassi() => _stepManager.chiediPermesso();
  Stream<void> seguiPassi() => _stepManager.letture().asyncMap((lettura) => registraLettura(lettura, DateTime.now())); // ascolta il sensore e salva una lettura lla volta
  
  //ricalcola i promemoria in base allo storico del diario
  Future<void> aggiornaPromemoria(Map<MealType, String> titolo, String corpo) async{
    final adesso = DateTime.now();
    final storico=await vociDal(
      DateTime(adesso.year, adesso.month, adesso.day - MealReminders.giorniIndietro)
    );
    final lista = MealReminders.prossimi(adesso, storico);
    await _notificationManager.programma(lista, titolo, corpo);
  }

  // trasforma la lettura del sensore in passi del giorno
   Future<void> registraLettura(int lettura, DateTime adesso) async{
      final oggi = DateTime(adesso.year, adesso.month, adesso.day);
      final ultima = await _stepManager.ultimaLettura();
      final nuovi = StepCalculator.passiNuovi(
        lettura: lettura,
        ultimaLettura: ultima?.lettura,
        stessoGiorno: ultima?.giorno == oggi
      );
      if(nuovi>0) await _databaseManager.aggiungiPassi(oggi, nuovi);
      await _stepManager.salvaLettura(lettura, oggi);
   }
}