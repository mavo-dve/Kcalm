import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StepManager{
  static const _chiaveLettura = 'passi_ultima_lettura';
  static const _chiaveGiorno = 'passi_ultimo_giorno';

  //da Android 10 serve il permesso utente
  Future<bool> chiediPermesso() async{
    final stato = await Permission.activityRecognition.request();
    return stato.isGranted;
  }

  //letture del sensore: passi tottali dall'accensione dell'utente
  Stream<int> letture() => Pedometer.stepCountStream.map((evento) => evento.steps);

  //ultima lettura salvata, null se non c'è ancora
  Future<({int lettura, DateTime giorno})?> ultimaLettura() async{
    final prefs = await SharedPreferences.getInstance();
    final lettura = prefs.getInt(_chiaveLettura);
    final giornoMs= prefs.getInt(_chiaveGiorno);
    if(lettura == null || giornoMs == null) return null;
    return(
      lettura: lettura,
      giorno: DateTime.fromMillisecondsSinceEpoch(giornoMs)
    ); // record
  }

  Future<void> salvaLettura(int lettura, DateTime giorno) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_chiaveLettura, lettura);
    await prefs.setInt(_chiaveGiorno, giorno.millisecondsSinceEpoch);
  }
}