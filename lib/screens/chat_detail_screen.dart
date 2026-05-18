import 'package:flutter/material.dart';
import 'add_friends_screen.dart';

class ChatDetailScreen extends StatefulWidget {

  final List<Map<String, dynamic>> members;

  const ChatDetailScreen({
    super.key,
    required this.members,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {

  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> messages = [
    {
      "name": "Emmy",
      "avatar": "assets/images/015.png",
      "text": "hi, this is Emmy",
      "isLeft": true
    },
    {
      "name": "Emmy",
      "avatar": "assets/images/015.png",
      "text": "It is a long established fact that a reader will be distracted by the",
      "isLeft": true
    },
    {
      "text": "as opposed to using 'Content here",
      "isLeft": false
    },
    {
      "text": "There are many variations of passages",
      "isLeft": false
    },
    {
      "name": "Gil Hajoon",
      "avatar": "assets/images/014.png",
      "text": "It is a long established fact",
      "isLeft": true
    },
  ];

  void sendMessage() {

    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        "text": _controller.text,
        "isLeft": false
      });
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        centerTitle: true,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            // GROUP AVATAR
            SizedBox(
              width: 70,
              height: 40,

              child: Stack(
                children: [

                  for (int i = 0;
                      i < widget.members.length && i < 2;
                      i++)

                    Positioned(
                      left: i * 22,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundImage:
                            AssetImage(widget.members[i]["avatar"]),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // ADD BUTTON
            GestureDetector(
              onTap: () async {

                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddFriendsScreen(),
                  ),
                );

                if (result != null) {
                  setState(() {
                    widget.members.addAll(result);
                  });
                }

              },

              child: const CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFFE6F6F3),
                child: Icon(
                  Icons.add,
                  size: 18,
                  color: Color(0xFF00C2A8),
                ),
              ),
            )
          ],
        ),
      ),

      body: Column(
        children: [

          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              "Jan 28, 2020",
              style: TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: messages.length,

              itemBuilder: (context, index) {

                final msg = messages[index];

                if (msg["isLeft"]) {

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage(msg["avatar"]),
                      ),

                      const SizedBox(width: 8),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "${msg["name"]} 10:30 AM",
                            style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12),
                          ),

                          const SizedBox(height: 4),

                          _bubble(msg["text"], true)
                        ],
                      )
                    ],
                  );
                }

                return Align(
                  alignment: Alignment.centerRight,
                  child: _bubble(msg["text"], false),
                );
              },
            ),
          ),

          _inputBar()
        ],
      ),
    );
  }

  Widget _bubble(String text, bool left) {

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      constraints: const BoxConstraints(maxWidth: 250),

      decoration: BoxDecoration(
        color: left
            ? const Color(0xFF00C2A8)
            : Colors.grey[300],

        borderRadius: BorderRadius.circular(14),
      ),

      child: Text(
        text,
        style: TextStyle(
          color: left ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget _inputBar() {

    return Container(
      padding: const EdgeInsets.all(10),
      color: Colors.white,

      child: Row(
        children: [

          const Icon(Icons.mic, color: Colors.grey),

          const SizedBox(width: 10),

          const Icon(Icons.image, color: Colors.grey),

          const SizedBox(width: 10),

          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),

              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(25),
              ),

              child: TextField(
                controller: _controller,

                decoration: const InputDecoration(
                  hintText: "Type message",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          GestureDetector(
            onTap: sendMessage,

            child: const CircleAvatar(
              backgroundColor: Color(0xFF00C2A8),
              child: Icon(Icons.send, color: Colors.white),
            ),
          )
        ],
      ),
    );
  }
}

