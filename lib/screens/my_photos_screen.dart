import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/photo_provider.dart';
import '../providers/user_provider.dart';
import 'add_photos_screen.dart';

class MyPhotosScreen extends StatefulWidget {
  const MyPhotosScreen({super.key});

  @override
  State<MyPhotosScreen> createState() => _MyPhotosScreenState();
}

class _MyPhotosScreenState extends State<MyPhotosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserProvider>();
      final photoProvider = context.read<PhotoProvider>();
      final userId = userProvider.currentUser?.id;
      if (userId != null) {
        photoProvider.loadUserPhotos(userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProvider, PhotoProvider>(
      builder: (context, userProvider, photoProvider, child) {
        final userId = userProvider.currentUser?.id;
        if (userProvider.currentUser == null || photoProvider.isLoading) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              _buildFakeStatusBar(),
              _buildAppBar(context),
              Expanded(
                child: photoProvider.error != null 
                  ? Center(child: Text('Error: ${photoProvider.error}'))
                  : photoProvider.photos.isEmpty 
                    ? const Center(child: Text('No photos yet\nTap Add Photos to upload'))
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                          childAspectRatio: 1,
                        ),
                        itemCount: photoProvider.photos.length + 1, // +1 for add button
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return _buildAddPhotoButton(context);
                          }
                          final photo = photoProvider.photos[index - 1];
                          return _buildImageItem(photo.path);
                        },
                      ),
              ),
              Container(
                height: 5,
                width: 140,
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAddPhotoButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddPhotosScreen()),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF00D1B2).withOpacity(0.5), width: 1),
          borderRadius: BorderRadius.circular(2),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: Color(0xFF00D1B2), size: 35),
            SizedBox(height: 5),
            Text(
              "Add Photos",
              style: TextStyle(color: Color(0xFF00D1B2), fontSize: 10, fontWeight: FontWeight.bold)
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFakeStatusBar() {
    return Container(
      padding: const EdgeInsets.only(top: 12, left: 35, right: 25, bottom: 8),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("9:41", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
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

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, size: 35, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(right: 48),
                child: Text(
                  "My Photos",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageItem(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: Image.asset(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}

