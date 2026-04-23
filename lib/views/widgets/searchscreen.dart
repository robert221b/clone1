import 'package:flutter/material.dart';
//stateless to sateful
class SerarchScreen extends StatefulWidget {
  const SerarchScreen({super.key});

  @override
  State<SerarchScreen> createState() => _SerarchScreenState();
}

class _SerarchScreenState extends State<SerarchScreen> {
//listednames
  List<String> allNames = [
    "Katie Mizu",
    "Richard Zuck",
    "Richard wife",
    "Joesph Richard",
    "Kim Richard",
    "Richard William",
    "jimoni wong",
    "katie son",
  ];

  List<String> filteredNames = [];

  @override
  void initState() {
    super.initState();
    filteredNames = allNames;
  }

  void filterSearch(String query) {
    final results = allNames.where((name) {
      return name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredNames = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 9, 9, 9),

        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 3, 3, 3),
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),

        body: Stack(
          children: [
            //searchbar here
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 60,
                width: 325,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: TextField(
                  onChanged: filterSearch,
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: "Search contact...",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

             SizedBox(height: 15),

            // listview after search
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: ListView.separated(
                  padding: const EdgeInsets.only(top: 20),
                  itemCount: filteredNames.length,

                  itemBuilder: (context, index) {
                    return Container(
                      height: 87,
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        boxShadow: [
                                      BoxShadow(
                                        color: Colors.black26,
                                        blurRadius: 8,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                        color: const Color.fromARGB(255, 255, 255, 255),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor:
                                Color.fromARGB(255, 141, 135, 135),
                          ),
                          const SizedBox(width: 20),

                          Expanded(
                            child: Text(
                              filteredNames[index],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },

                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}