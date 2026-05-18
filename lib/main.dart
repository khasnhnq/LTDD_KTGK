import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/explore_screen.dart';
import 'screens/location_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'providers/user_provider.dart';
import 'providers/journey_provider.dart';
import 'providers/photo_provider.dart';
import 'providers/product_provider.dart';

import 'providers/chat_provider.dart';
import 'providers/location_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/explore_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, List<Widget>? screens}) : screens = screens ?? _defaultScreens;

  final List<Widget> screens;

  static const List<Widget> _defaultScreens = [
    ExploreScreen(),
    LocationScreen(),
    ChatScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 450,
          height: MediaQuery.of(context).size.height,
          child: SafeArea(
            child: widget.screens[_currentIndex],
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        width: 450,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
            BottomNavigationBarItem(
              icon: Badge(
                label: Text("2"),
                child: Icon(Icons.notifications_outlined),
              ),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Load current user on app start
    // loadCurrentUser will be called inside UserProvider constructor
    // (prevents ProviderNotFoundException during initialization).
  }

  @override
  Widget build(BuildContext context) {
return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => JourneyProvider()),
        ChangeNotifierProvider(create: (_) => PhotoProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Travel App',
        theme: ThemeData(primarySwatch: Colors.teal),
        home: const MainScreen(),
      ),
    );
  }
}

