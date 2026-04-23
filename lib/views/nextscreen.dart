// import 'package:clone1/views/widgets/chatbubblegreen.dart';
// import 'package:clone1/views/widgets/chatbubblewhite.dart';
// import 'package:flutter/material.dart';

// class Nextscreen extends StatelessWidget {
//   const Nextscreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: Color.fromARGB(255, 155, 242, 88),
//         appBar: AppBar(
//           backgroundColor: Color.fromARGB(255, 155, 242, 88),
//           leading: IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.arrow_back),
//             color: Colors.white,
//           ),
//         ),
//         body: Column
//         (
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Expanded(
//                   child: Container(
//                     width: 350,
//                     height: 96,
//                     margin: EdgeInsets.only(left: 25,right: 25),
//                     padding: EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Color.fromARGB(255, 255, 255, 255),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Row(
//                       children: [
//                         CircleAvatar(
//                           radius: 30,
//                           backgroundColor:
//                               Color.fromARGB(255, 217, 209, 209),
//                         ),
//                         SizedBox(width: 20),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "Katie Mizu",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 22,
//                                 ),
//                               ),
//                             ],
                            
//                           ),
                          
//                         ),
//                       ],
//                     ),
                    
//                   ),
                  
//                 ),
            
//               ],
//             ),
//           Expanded(
//             child: Column(
//                 children: [
//                   Container(
//                     width: double.maxFinite,
//                     height: 586,
//                     margin: EdgeInsets.only(top: 50),
//                     padding: EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//             color: Color.fromARGB(255, 100, 100, 100),
//             borderRadius: BorderRadius.circular(20),
//                     ),
//                     child:
//               // White bubble (LEFT)
//              Column(
//                 children: [
//                     Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [Chatbubblewhite()],
//                     ),
//                     SizedBox(height: 10),
//                     Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [Chatbubblegreen()],
//                     ),
//                     // Spacer(),
//                      Padding(
//              padding: const EdgeInsets.all(8.0),
//              child: Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [Chatbubblegreen()],
//             ),
//                      ),
//             Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [Chatbubblewhite()],
//                     ),
//                 ],
//               ),
             
//               ),
//              ]),
//           )])),
//         );
//   }

//   // Column bodybox() {
//   //   return Column(
//   //          children: [ Container(
//   //           width: double.maxFinite,
//   //           height: 586,
//   //           margin: EdgeInsets.only(top: 50),
//   //           padding: EdgeInsets.all(20),
//   //           decoration: BoxDecoration(
//   //             color: Color.fromARGB(255, 100, 100, 100),
//   //             borderRadius: BorderRadius.circular(20),
              
//   //           ),
//   //           child: Column(
//   //             children: [
//   //               Chatbubblegreen(),
//   //               Chatbubblewhite()
//   //             ],
//   //           ),
//   //         ),
//   //          ],
//   //        );
//   // }

// }

import 'package:flutter/material.dart';
import 'package:clone1/views/widgets/chatbubblegreen.dart';
import 'package:clone1/views/widgets/chatbubblewhite.dart';

class Nextscreen extends StatelessWidget {
  final String name;
final List<String> incoming;
final List<String> sending;
  const Nextscreen({super.key,required this.name, required this.incoming, required this.sending });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 3, 3, 3),

        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 5, 5, 5),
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
            Container(
              height: 96,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 228, 222, 222),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Color.fromARGB(255, 255, 255, 255),
                  ),
                  const SizedBox(width: 15),
                   Text(
                    name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 🔹 CHAT AREA
            Expanded(
              child: Container(
                padding:  EdgeInsets.all(10),
                margin:  EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color:  Color.fromARGB(255, 100, 100, 100),
                  borderRadius: BorderRadiusDirectional.only(topStart:Radius.circular(20) , topEnd:Radius.circular(20) ),
                ),
                child: Column(
                  children: [
                    // 🔹 MESSAGES (SCROLLABLE)
                    Expanded(
                      child: ListView(
                        padding:  EdgeInsets.all(10),
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children:  [Chatbubblewhite(incoming: incoming[0],)],
                          ),
                           SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children:  [Chatbubblegreen(rply: sending[0],)],
                          ),
                           SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children:  [Chatbubblegreen(rply: sending[1],)],
                          ),
                           SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children:  [Chatbubblewhite(incoming:incoming[1],)],
                          ),
                          
                           SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children:  [Chatbubblewhite(incoming:incoming[0],)],
                          ),
                        ],
                      ),
                    ),

                    // 🔹 INPUT FIELD
                    ChatField(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 CHAT INPUT WIDGET
class ChatField extends StatelessWidget {
  const ChatField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      color: Colors.transparent,
      child: Row(
        children: [
          // TEXT INPUT
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          // SEND BUTTON
          CircleAvatar(
            backgroundColor: Colors.green,
            child: IconButton(
              onPressed: () {
                // TODO send message logic
              },
              icon: const Icon(Icons.send, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}