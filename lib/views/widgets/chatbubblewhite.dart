import 'package:flutter/material.dart';

class Chatbubblewhite extends StatelessWidget {
 final String? incoming;
  const Chatbubblewhite({super.key, this.incoming});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:50,
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.only(topEnd: Radius.circular(20),topStart: Radius.circular(20),bottomEnd: Radius.circular(20)),
        color: Colors.white
      ),
      child: Center(child: Text(incoming??""),
      ),
    );
  }
}