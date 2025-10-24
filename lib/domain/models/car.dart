import 'package:flutter/material.dart';

class Car{

  int id;
  String name;
  String status;
  ImageProvider? number;
  ImageProvider? car;

  Car({
    required this.id,
    required this.name,
    required this.status,
    required this.number,
    required this.car});

  @override
  String toString() {
    return 'Car{id: $id, name: $name, number: $number, status: $status, car: $car}';
  }


}