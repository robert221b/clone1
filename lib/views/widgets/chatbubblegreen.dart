import 'package:flutter/material.dart';

class Chatbubblegreen extends StatelessWidget {
  final String rply;
  const Chatbubblegreen({super.key, required this.rply});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: Container(
        height:50,
        width: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadiusDirectional.only(topEnd: Radius.circular(20),topStart: Radius.circular(20),bottomStart: Radius.circular(20)),
          color: Colors.greenAccent
        ),
        child: Center(child: Text(rply,textAlign: TextAlign.center,)),
      ),
    );
  }
}