import 'package:clone1/views/nextscreen.dart';
import 'package:clone1/views/widgets/searchcustoms.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;

  List<String> allNames = [
    "Katie Mizu","Richard Zuck","Richard wife","Joesph Richard",
    "Kim Richard","Richard William","Jimoni Wong","Tanjiro kamdo",
    "Zenitsu agasagtsma","Tony Stark","Peter parker","Steve rogers",
    "Shinobu","Insouke","Akazha","Musan","Tom holland",
    "Lionel Messi","Cristano ronaldo","Neymar jr","Zoro","nezuko","Leo",
  ];

  List<String> allMessages = List.generate(23, (index) => "Sample message");

  List<String> filteredNames = [];
  List<String> filteredMessages = [];

  @override
  void initState() {
    super.initState();
    filteredNames = List.from(allNames);
    filteredMessages = List.from(allMessages);
  }

  void filterSearch(String query) {
    List<String> tempNames = [];
    List<String> tempMessages = [];

    for (int i = 0; i < allNames.length; i++) {
      if (allNames[i].toLowerCase().contains(query.toLowerCase())) {
        tempNames.add(allNames[i]);
        tempMessages.add(allMessages[i]);
      }
    }

    setState(() {
      filteredNames = tempNames;
      filteredMessages = tempMessages;
    });
  }

  @override
  Widget build(BuildContext context) {
   Map<String, List<String>> sentMessages = {
  for (var name in allNames)
    name: ["Hi $name!", "How are you?"]
};

Map<String, List<String>> receivedMessages = {
  for (var name in allNames)
    name: ["Hello!", "I'm fine 👍"]
};
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 7, 7, 7),
        body: Stack(
          children: [

            Column(
              children: [

                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: CircleAvatar(radius: 25),
                    ),
                    const Text(
                      "Hi, Alexandro!",
                      style: TextStyle(
                        fontSize: 25,
                        fontFamily: 'times',
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      isSearching = true;
                    });
                  },
                  child: AbsorbPointer(
                    child: SearchBarCustom(),
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(248, 224, 224, 220),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ListView.separated(
                      itemCount: filteredNames.length,
                      itemBuilder: (context, index) {
                        String name = filteredNames[index];

                        return InkWell(
                          onTap: () {
                            setState(() {
                              isSearching = false;
                            });

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Nextscreen(
                                  name: name,
                                  incoming: receivedMessages[name] ?? [],
                                  sending: sentMessages[name] ?? [],
                                ),
                              ),
                            );
                          },
                          child: Container(
                            height: 90,
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Row(
                              children: [
                                const CircleAvatar(radius: 22),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        filteredMessages[index],
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(height: 15),
                    ),
                  ),
                ),
              ],
            ),

            if (isSearching)
              Container(
                color: Colors.black54,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Container(
                        height: 55,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          autofocus: true,
                          onChanged: filterSearch,
                          decoration: InputDecoration(
                            icon: const Icon(Icons.search),
                            hintText: "Search...",
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                setState(() {
                                  isSearching = false;
                                  filteredNames = List.from(allNames);
                                  filteredMessages = List.from(allMessages);
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}