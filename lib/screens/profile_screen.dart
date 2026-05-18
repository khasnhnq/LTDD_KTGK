import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../models/user_model.dart';
import '../widgets/journey_card.dart';
import 'my_journeys_screen.dart';
import 'my_photos_screen.dart';
import 'notifications_screen.dart';
import 'settings_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        if (userProvider.isLoading) {
          return const Scaffold(
            backgroundColor: Color(0xFFECEFF1),
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (userProvider.error != null) {
          return Scaffold(
            backgroundColor: Color(0xFFECEFF1),
            body: Center(child: Text('Error: ${userProvider.error}')),
          );
        }
        if (userProvider.currentUser == null) {
          return const Scaffold(
            backgroundColor: Color(0xFFECEFF1),
            body: Center(child: Text('No user data')),
          );
        }

        final user = userProvider.currentUser!;
        return Scaffold(
          backgroundColor: const Color(0xFFECEFF1),
          body: SafeArea(
            child: Column(
              children: [
                _buildFakeStatusBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderWithInfo(context, user),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MyPhotosScreen()),
                          ),
                          child: _buildSectionTitle("My Photos"),
                        ),
                        _buildPhotoGrid(),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MyJourneysScreen()),
                          ),
                          child: _buildSectionTitle("My Journeys"),
                        ),
                        JourneyCard(
                          journeyId: 'journey_1',
                          title: "A memory in Danang",
                          location: "Danang, Vietnam",
                          date: "Jan 20, 2020",
                          mainImg: 'assets/images/07.png',
                          sideImg1: 'assets/images/08.png',
                          sideImg2: 'assets/images/09.png',
                        ),
                        JourneyCard(
                          journeyId: 'journey_2',
                          title: "Sapa in spring",
                          location: "Sapa, Vietnam",
                          date: "Mar 15, 2021",
                          mainImg: 'assets/images/010.png',
                          sideImg1: 'assets/images/011.png',
                          sideImg2: 'assets/images/012.png',
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFakeStatusBar() {
    return Container(
      padding: const EdgeInsets.only(top: 8, left: 35, right: 20, bottom: 8),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "9:41",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
          ),
          Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 18),
              SizedBox(width: 5),
              Icon(Icons.wifi, size: 18),
              SizedBox(width: 5),
              Icon(Icons.battery_full, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderWithInfo(BuildContext context, UserModel user) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        user.coverImage.isNotEmpty 
          ? Image.asset(
              user.coverImage,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Image.asset(
                'assets/images/01.png',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          : Image.asset(
              'assets/images/01.png',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
        Positioned(
          top: 15,
          right: 15,
          child: GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen())),
            child: const Icon(Icons.settings, color: Colors.white, size: 20),
          ),
        ),
        Positioned(
          bottom: 10,
          right: 50,
          child: GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen())),
            child: const Icon(Icons.edit, color: Colors.white, size: 24),
          ),
        ),
        const Positioned(bottom: 10, right: 15, child: Icon(Icons.camera_alt, color: Colors.white, size: 20)),
        Positioned(
          bottom: -45,
          left: 20,
          right: 20,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: CircleAvatar(
                      radius: 45,
                      backgroundImage: user.avatar.isNotEmpty 
                          ? AssetImage(user.avatar) 
                          : const AssetImage('assets/images/02.png'),
                    ),
                  ),
                  Positioned(
                    bottom: -5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        user.fullName,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        user.email,
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      if (user.bio.isNotEmpty)
                        Text(
                          user.bio,
                          style: const TextStyle(fontSize: 12, color: Colors.black87),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(
            width: 25,
            child: Stack(
              children: const [
                Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                Positioned(left: 7, child: Icon(Icons.chevron_right, color: Colors.grey, size: 20)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildRoundedImage('assets/images/03.png', 110)),
              SizedBox(width: 5),
              Expanded(child: _buildRoundedImage('assets/images/04.png', 110)),
              SizedBox(width: 5),
              Expanded(child: _buildRoundedImage('assets/images/05.png', 110)),
            ],
          ),
          SizedBox(height: 5),
          _buildRoundedImage('assets/images/06.png', 150),
        ],
      ),
    );
  }

  Widget _buildRoundedImage(String path, double height) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Image.asset(path, height: height, width: double.infinity, fit: BoxFit.cover),
    );
  }
}

