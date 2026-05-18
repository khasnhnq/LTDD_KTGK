import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'chat_detail_screen.dart';
import '../providers/chat_provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatProvider>().loadConversations();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearch(),
            Expanded(
              child: Consumer<ChatProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    itemCount: provider.conversations.length,
                    itemBuilder: (context, index) {
                      final chat = provider.conversations[index];
                      return _chatItem(
                        context,
                        chat.otherUserAvatar,
                        chat.otherUserName,
                        chat.lastMessage,
                        chat.time,
                        unread: chat.unread,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          Image.asset("assets/images/013.png", height: 200, width: double.infinity, fit: BoxFit.cover),
          Container(height: 200, color: Colors.black.withOpacity(0.2)),
          const Positioned(
            top: 12, left: 35, right: 25,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("9:41", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Row(children: [
                  Icon(Icons.signal_cellular_alt, color: Colors.white),
                  SizedBox(width: 5),
                  Icon(Icons.wifi, color: Colors.white),
                  SizedBox(width: 5),
                  Icon(Icons.battery_full, color: Colors.white),
                ])
              ],
            ),
          ),
          Positioned(
            top: 60, right: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
              child: const Icon(Icons.search, color: Colors.white),
            ),
          ),
          const Positioned(
            bottom: 25, left: 20,
            child: Text("Chat", style: TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(30)),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(icon: Icon(Icons.search), hintText: "Search Chat", border: InputBorder.none),
        onChanged: (query) {
          context.read<ChatProvider>().searchConversations(query);
        },
      ),
    );
  }

  Widget _chatItem(BuildContext context, String avatar, String name, String message, String time, {int unread = 0}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(
              members: [
                {"name": name, "avatar": avatar}
              ],
            ),
          ),
        );
      },
      child: ListTile(
        leading: CircleAvatar(radius: 28, backgroundImage: AssetImage(avatar)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        titleAlignment: ListTileTitleAlignment.top,
        subtitle: Text(message, style: const TextStyle(fontSize: 12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        trailing: SizedBox(
          width: 50,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              if (unread > 0) ...[
                const SizedBox(height: 2),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  child: Text(unread.toString(), style: const TextStyle(color: Colors.white, fontSize: 10)),
                )
              ]
            ],
          ),
        ),
      ),
    );
  }
}

