
import 'package:clone1/views/widgets/searchcustoms.dart';
import 'package:flutter/material.dart';

class SerarchScreen extends StatelessWidget {
  const SerarchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 155, 242, 88),

        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 154, 214, 62),
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),

        body: Column(
          children: [
            // 🔹 HEADER
           SearchBarCustom(),

             SizedBox(height: 15),

            // 🔹 CHAT AREA
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 74, 14, 14),
                  borderRadius: BorderRadius.circular(20),
                ),
               
                ),
              ),
  ]
  ),));
  
  }
}