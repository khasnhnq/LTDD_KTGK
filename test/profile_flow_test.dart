import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:Fellow4U/main.dart';
import 'package:Fellow4U/screens/profile_screen.dart';
import 'package:Fellow4U/providers/chat_provider.dart';
import 'package:Fellow4U/providers/explore_provider.dart';
import 'package:Fellow4U/providers/journey_provider.dart';
import 'package:Fellow4U/providers/location_provider.dart';
import 'package:Fellow4U/providers/notification_provider.dart';
import 'package:Fellow4U/providers/photo_provider.dart';
import 'package:Fellow4U/providers/product_provider.dart';
import 'package:Fellow4U/providers/user_provider.dart';
import 'package:Fellow4U/models/user_model.dart';

void main() {
  late UserModel initialUser;

  setUp(() {
    initialUser = UserModel(
      id: 'user_1',
      firstName: 'Yoo',
      lastName: 'Jin',
      email: 'yoojin@gmail.com',
      avatar: 'assets/images/02.png',
      coverImage: 'assets/images/01.png',
      bio: 'Traveler',
      createdAt: DateTime(2020, 1, 1),
    );

    currentUser = initialUser;
  });

  Widget buildTestApp(Widget child) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<UserProvider>(create: (_) => UserProvider()),
        ChangeNotifierProvider<ExploreProvider>(
          create: (_) => ExploreProvider(),
        ),
        ChangeNotifierProvider<PhotoProvider>(create: (_) => PhotoProvider()),
        ChangeNotifierProvider<JourneyProvider>(
          create: (_) => JourneyProvider(),
        ),
        ChangeNotifierProvider<NotificationProvider>(
          create: (_) => NotificationProvider(),
        ),
        ChangeNotifierProvider<ChatProvider>(create: (_) => ChatProvider()),
        ChangeNotifierProvider<LocationProvider>(
          create: (_) => LocationProvider(),
        ),
        ChangeNotifierProvider<ProductProvider>(
          create: (_) => ProductProvider(),
        ),
      ],
      child: MaterialApp(home: child),
    );
  }

  testWidgets(
    'TC_001: Profile screen shows avatar, name, email, cover image, My Photos and My Journeys',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Yoo Jin'), findsOneWidget);
      expect(find.text('yoojin@gmail.com'), findsOneWidget);
      expect(find.text('My Photos'), findsWidgets);
      expect(find.text('My Journeys'), findsWidgets);
      expect(find.byType(Image), findsWidgets);
    },
  );

  testWidgets(
    'TC_002: Tap My Photos from Profile navigates to MyPhotosScreen',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('My Photos').first);
      await tester.pumpAndSettle();

      expect(find.text('My Photos'), findsWidgets);
      expect(find.text('Add Photos'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsWidgets);
    },
  );

  testWidgets(
    'TC_003: Tap My Journeys from Profile navigates to MyJourneysScreen',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('My Journeys').first);
      await tester.pumpAndSettle();

      expect(find.text('My Journeys'), findsOneWidget);
      expect(find.text('A memory in Danang'), findsOneWidget);
      expect(find.text('Sapa in spring'), findsOneWidget);
    },
  );

  testWidgets(
    'TC_004: Bottom navigation Notifications opens NotificationsScreen',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const MainScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.notifications_outlined).first);
      await tester.pumpAndSettle();

      expect(find.text('Notifications'), findsWidgets);
      expect(find.byType(ListView), findsWidgets);
    },
  );

  testWidgets(
    'TC_005 and TC_018: Settings icon opens SettingsScreen and Edit Profile is available',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.settings).first);
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('EDIT PROFILE'), findsOneWidget);

      await tester.tap(find.text('EDIT PROFILE'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Profile'), findsOneWidget);
      expect(find.text('First Name'), findsOneWidget);
      expect(find.text('Last Name'), findsOneWidget);
    },
  );

  testWidgets(
    'TC_006: Update profile success and new name appears on ProfileScreen',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.settings).first);
      await tester.pumpAndSettle();

      await tester.tap(find.text('EDIT PROFILE'));
      await tester.pumpAndSettle();

      final firstNameField = find.text('First Name');
      expect(firstNameField, findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'Hana');
      await tester.pumpAndSettle();

      await tester.tap(find.text('SAVE'));
      await tester.pumpAndSettle();

      // Return to ProfileScreen
      await tester.tap(find.byIcon(Icons.close).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.close).first);
      await tester.pumpAndSettle();

      expect(find.text('Hana Jin'), findsOneWidget);
    },
  );
}
