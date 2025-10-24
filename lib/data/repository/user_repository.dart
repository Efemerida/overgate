import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:overgate/domain/models/address.dart';
import 'package:overgate/domain/models/car.dart';
import 'package:overgate/domain/models/user.dart';

class UserRepository{

  Future<User> getUser() async{
    return User(id:0, name: 'Иван', surname: 'Иванов', patronimic: 'Иванович', numberOfPhone: '88005553535', email: "email@email.ru",
    cars: [
      Car(id: 0, name:  "Lada", number: AssetImage('assets/img/number_car.png'),
          car: AssetImage('assets/img/car.png'), status: 'В обработке',),
      Car(id: 0, name:  "Lada", number: AssetImage('assets/img/number_car.png'),
          car: AssetImage('assets/img/car.png'), status: 'В обработке'),
    ],
    addresses: [
      Address(0, 'г. Саратов. ул. Московская, д.8')
    ]);
  }


}