class MessageModel {
  final String id;
  final String senderId;
  final String receiverId;
  final String text;
  final String? imageUrl;
  final bool isLeft;
  final DateTime createdAt;
  final String? senderName;
  final String? senderAvatar;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.text,
    this.imageUrl,
    required this.isLeft,
    required this.createdAt,
    this.senderName,
    this.senderAvatar,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? '',
      senderId: json['senderId'] ?? '',
      receiverId: json['receiverId'] ?? '',
      text: json['text'] ?? '',
      imageUrl: json['imageUrl'],
      isLeft: json['isLeft'] ?? true,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      senderName: json['senderName'],
      senderAvatar: json['senderAvatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'text': text,
      'imageUrl': imageUrl,
      'isLeft': isLeft,
      'createdAt': createdAt.toIso8601String(),
      'senderName': senderName,
      'senderAvatar': senderAvatar,
    };
  }
}

// Mock messages
List<Map<String, dynamic>> mockMessages = [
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

// Chat conversation model
class ChatConversation {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String otherUserAvatar;
  final String lastMessage;
  final String time;
  final int unread;
  final DateTime updatedAt;

  ChatConversation({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserAvatar,
    required this.lastMessage,
    required this.time,
    this.unread = 0,
    required this.updatedAt,
  });

  factory ChatConversation.fromJson(Map<String, dynamic> json) {
    return ChatConversation(
      id: json['id'] ?? '',
      otherUserId: json['otherUserId'] ?? '',
      otherUserName: json['otherUserName'] ?? '',
      otherUserAvatar: json['otherUserAvatar'] ?? '',
      lastMessage: json['lastMessage'] ?? '',
      time: json['time'] ?? '',
      unread: json['unread'] ?? 0,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'otherUserId': otherUserId,
      'otherUserName': otherUserName,
      'otherUserAvatar': otherUserAvatar,
      'lastMessage': lastMessage,
      'time': time,
      'unread': unread,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

// Mock chat conversations
List<ChatConversation> mockConversations = [
  ChatConversation(
    id: 'chat_1',
    otherUserId: 'user_2',
    otherUserName: 'Tuan Tran',
    otherUserAvatar: 'assets/images/014.png',
    lastMessage: "It's a beautiful place",
    time: "10:30 AM",
    unread: 0,
    updatedAt: DateTime(2020, 1, 28, 10, 30),
  ),
  ChatConversation(
    id: 'chat_2',
    otherUserId: 'user_3',
    otherUserName: 'Emmy',
    otherUserAvatar: 'assets/images/015.png',
    lastMessage: "We can start at 8am",
    time: "10:30 AM",
    unread: 2,
    updatedAt: DateTime(2020, 1, 28, 10, 30),
  ),
  ChatConversation(
    id: 'chat_3',
    otherUserId: 'user_4',
    otherUserName: 'Khai Ho',
    otherUserAvatar: 'assets/images/016.png',
    lastMessage: "See you tomorrow",
    time: "11:30 AM",
    unread: 0,
    updatedAt: DateTime(2020, 1, 28, 11, 30),
  ),
];
