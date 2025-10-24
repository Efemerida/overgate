import 'package:flutter/material.dart';
import 'package:overgate/static/text_styles.dart';

class ErrorComponent extends StatelessWidget{
  const ErrorComponent({super.key, this.message = 'Что-то пошло не так'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message, style: TextStyle(
        fontSize: 34,
        color: Colors.red,
        fontWeight: FontWeight.w500
      ),),
    );
  }





}