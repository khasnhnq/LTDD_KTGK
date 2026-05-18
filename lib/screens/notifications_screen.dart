import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notification_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationProvider>().loadNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Consumer<NotificationProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: provider.notifications.length,
                    itemBuilder: (context, index) {
                      final notif = provider.notifications[index];
                      return _buildNotificationItem(
                        avatar: notif.avatar,
                        statusIcon: notif.statusIcon,
                        badgeColor: notif.badgeColor,
                        content: notif.content,
                        time: notif.time,
                        isSystem: notif.isSystem,
                        showButton: notif.showButton,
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

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          Image.asset(
            'assets/images/013.png',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.black.withOpacity(0.2),
          ),
          const Positioned(
            top: 12, left: 35, right: 25,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("9:41", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                Row(
                  children: [
                    Icon(Icons.signal_cellular_alt, color: Colors.white, size: 18),
                    SizedBox(width: 5),
                    Icon(Icons.wifi, color: Colors.white, size: 18),
                    SizedBox(width: 5),
                    Icon(Icons.battery_full, color: Colors.white, size: 20),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            top: 60,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
              child: const Icon(Icons.search, color: Colors.white, size: 22),
            ),
          ),
          const Positioned(
            bottom: 25,
            left: 20,
            child: Text(
              "Notifications",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    String? avatar,
    required IconData statusIcon,
    required Color badgeColor,
    required String content,
    required String time,
    bool isSystem = false,
    bool showButton = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: isSystem ? const Color(0xFF00D1B2) : Colors.grey[200],
                backgroundImage: avatar != null ? AssetImage(avatar) : null,
                child: isSystem
                  ? const Text("b", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))
                  : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2)
                  ),
                  child: Icon(statusIcon, color: Colors.white, size: 12),
                ),
              )
            ],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  content,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4)
                ),
                const SizedBox(height: 5),
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                if (showButton) ...[
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00D1B2),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text("Leave Review", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}

