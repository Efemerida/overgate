import 'package:flutter/cupertino.dart';
import 'package:overgate/domain/models/address.dart';
import 'package:overgate/domain/models/car.dart';

class User {
  int id;
  String name;
  String surname;
  String patronimic;
  String numberOfPhone;
  String? email;
  ImageProvider? avatar;
  List<Car> cars;
  List<Address> addresses;


  User({
    required this.id,
    required this.name,
    required this.surname,
    required this.patronimic,
    required this.numberOfPhone,
    this.email,
    this.avatar,
    this.cars = const[],
    this.addresses = const[]
  });

  @override
  String toString() {
    return 'User{id: $id, name: $name, surname: $surname, patronimic: $patronimic, numberOfPhone: $numberOfPhone, email: $email, avatar: $avatar, cars: $cars}';
  }
}
