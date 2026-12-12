import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:kcalm/model/objects/Enums.dart';
import 'package:kcalm/model/support/MealReminders.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;


class NotificationManager{
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  static const _dettagli = NotificationDetails(
    android: AndroidNotificationDetails(
      'promemoria_pasti',
      "Promemoria pasti",
      importance: Importance.high,
      priority: Priority.high
    )
  );

  // fuso orario del telefono e plugin
  Future<void> inizializza() async{
    tz.initializeTimeZones();
    final fuso=await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(fuso.identifier));

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      )
    );
  }

  //da android 13 serve il permesso dell'utente
  Future<bool> chiediPermesso() async{
    final android=_plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await android?.requestNotificationsPermission() ?? false;
  }

  //cancella vecchi promemoria e imposta i nuovi
  Future<void> programma(List<Promemoria> lista, Map<MealType, String> titolo, String corpo) async{
    await _plugin.cancelAll();
    for(final p in lista){
      await _plugin.zonedSchedule(
        id: p.id,
        title: titolo[p.pasto],
        body: corpo,
        scheduledDate: tz.TZDateTime.from(p.quando, tz.local),
        notificationDetails: _dettagli,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle
      );
    }
  }


}