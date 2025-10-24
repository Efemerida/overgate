import 'package:overgate/domain/models/history_event.dart';
import 'package:overgate/domain/models/user.dart';

class HistoryEventsRepository{


  Future<List<HistoryEvent>> getHistoryEvents(User user)async{
    return [
      HistoryEvent(0,  "Проезд разрешен!",  'В 12:00 вы прибыли на парковку', DateTime.utc(2025, 10, 10)),
      HistoryEvent(1,  "Проезд разрешен!",  'В 13:00 вы убыли с парковки', DateTime.utc(2025, 10, 11)),
      HistoryEvent(2,  "Проезд разрешен!",  'Ваш автомобиль "LADA" одобрен!',DateTime.utc(2025, 10, 12)),
      HistoryEvent(3,  "Проезд разрешен!",  'Ваш автомобиль "BMW" не смог пройти проверку(',DateTime.utc(2025, 10, 13)),
      HistoryEvent(4,  "Проезд разрешен!",  'Ваш автомобиль "BMW" не смог пройти проверку(',DateTime.utc(2025, 10, 13)),
      HistoryEvent(5,  "Проезд разрешен!",  'Ваш автомобиль "BMW" не смог пройти проверку(',DateTime.utc(2025, 10, 13)),
      HistoryEvent(6,  "Проезд разрешен!",  'Ваш автомобиль "BMW" не смог пройти проверку(',DateTime.utc(2025, 10, 13)),
      HistoryEvent(7,  "Проезд разрешен!",  'Ваш автомобиль "BMW" не смог пройти проверку(',DateTime.utc(2025, 10, 13)),
    ];

  }

}