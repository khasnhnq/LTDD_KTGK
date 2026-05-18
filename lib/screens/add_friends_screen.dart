import 'package:flutter/material.dart';

class AddFriendsScreen extends StatefulWidget {
  const AddFriendsScreen({super.key});

  @override
  State<AddFriendsScreen> createState() => _AddFriendsScreenState();
}

class _AddFriendsScreenState extends State<AddFriendsScreen> {

  List<Map<String, dynamic>> friends = [
    {"name": "Pena Valdez", "avatar": "assets/images/014.png", "selected": false},
    {"name": "Gil Hajoon", "avatar": "assets/images/015.png", "selected": true},
    {"name": "Fitzgerald", "avatar": "assets/images/016.png", "selected": false},
    {"name": "KerriBarber", "avatar": "assets/images/017.png", "selected": true},
    {"name": "WhiteCastaneda", "avatar": "assets/images/018.png", "selected": false},
  ];

  List<Map<String, dynamic>> selectedFriends = [];

  @override
  void initState() {
    super.initState();
    selectedFriends = friends.where((f) => f["selected"]).toList();
  }

  void toggleFriend(int index) {
    setState(() {

      friends[index]["selected"] = !friends[index]["selected"];

      if (friends[index]["selected"]) {
        selectedFriends.add(friends[index]);
      } else {
        selectedFriends.remove(friends[index]);
      }

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // STATUS BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "9:41",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  Row(
                    children: [
                      Icon(Icons.signal_cellular_alt, size: 18),
                      SizedBox(width: 5),
                      Icon(Icons.wifi, size: 18),
                      SizedBox(width: 5),
                      Icon(Icons.battery_full, size: 20),
                    ],
                  )
                ],
              ),
            ),

            // APP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [

                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Add Friends",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pop(context, selectedFriends);
                    },
                    child: const Text(
                      "DONE",
                      style: TextStyle(
                          color: Color(0xFF00C2A8),
                          fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // SEARCH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search),
                    hintText: "Search Friend",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // SELECTED FRIENDS AVATAR
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: selectedFriends.length,
                itemBuilder: (context, index) {

                  final friend = selectedFriends[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),

                    child: Stack(
                      children: [

                        CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(friend["avatar"]),
                        ),

                        Positioned(
                          right: 0,
                          top: 0,
                          child: GestureDetector(

                            onTap: () {

                              int originalIndex =
                                  friends.indexOf(friend);

                              toggleFriend(originalIndex);
                            },

                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),

            const Divider(),

            // FRIEND LIST
            Expanded(
              child: ListView.builder(
                itemCount: friends.length,

                itemBuilder: (context, index) {

                  final friend = friends[index];

                  return ListTile(

                    leading: CircleAvatar(
                      backgroundImage: AssetImage(friend["avatar"]),
                    ),

                    title: Text(friend["name"]),

                    trailing: GestureDetector(

                      onTap: () => toggleFriend(index),

                      child: Container(
                        width: 26,
                        height: 26,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey),
                          color: friend["selected"]
                              ? const Color(0xFF00C2A8)
                              : Colors.transparent,
                        ),

                        child: friend["selected"]
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 18)
                            : null,
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

