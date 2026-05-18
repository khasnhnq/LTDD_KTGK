import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journey_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/journey_card.dart';
import 'add_journey_screen.dart';

class MyJourneysScreen extends StatefulWidget {
  const MyJourneysScreen({super.key});

  @override
  State<MyJourneysScreen> createState() => _MyJourneysScreenState();
}

class _MyJourneysScreenState extends State<MyJourneysScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserProvider>();
      final journeyProvider = context.read<JourneyProvider>();
      final userId = userProvider.currentUser?.id;
      if (userId != null) {
        journeyProvider.loadUserJourneys(userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProvider, JourneyProvider>(
      builder: (context, userProvider, journeyProvider, child) {
        final userId = userProvider.currentUser?.id;
        if (userProvider.currentUser == null || journeyProvider.isLoading) {
          return const Scaffold(
            backgroundColor: Color(0xFFF5F5F5),
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          backgroundColor: const Color(0xFFF5F5F5),
          body: Column(
            children: [
              _buildFakeStatusBar(),
              _buildAppBar(context),
              Expanded(
                child: journeyProvider.error != null 
                  ? Center(child: Text('Error: ${journeyProvider.error}'))
                  : journeyProvider.userJourneys.isEmpty 
                    ? const Center(child: Text('No journeys yet\nTap Add Journey to create'))
                    : RefreshIndicator(
                        onRefresh: () async {
                          if (userId != null) {
                            await journeyProvider.loadUserJourneys(userId);
                          }
                        },
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          itemCount: journeyProvider.userJourneys.length,
                          itemBuilder: (context, index) {
                            final journey = journeyProvider.userJourneys[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: JourneyCard(
                                journeyId: journey.id,
                                title: journey.title,
                                location: journey.location,
                                date: journey.date.toString().substring(0, 10),
                                mainImg: journey.mainImg,
                                sideImg1: journey.sideImg1,
                                sideImg2: journey.sideImg2,
                                remainingImages: journey.remainingImages,
                              ),
                            );
                          },
                        ),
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

  Widget _buildAddJourneyButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddJourneyScreen()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF00D1B2), width: 1.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: Color(0xFF00D1B2), size: 28),
              SizedBox(width: 8),
              Text(
                "Add Journey",
                style: TextStyle(
                  color: Color(0xFF00D1B2),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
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
                  "My Journeys",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

