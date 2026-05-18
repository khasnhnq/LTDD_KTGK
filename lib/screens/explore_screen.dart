import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/explore_provider.dart';
import '../models/journey_model.dart';
import '../models/friend_model.dart';
import 'post_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreProvider>().loadExploreData();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    if (query.isNotEmpty) {
      context.read<ExploreProvider>().search(query);
    } else {
      context.read<ExploreProvider>().clearSearch();
    }
  }

  void _navigateToPostDetail(JourneyModel journey) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PostDetailScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ExploreProvider>(
      builder: (context, exploreProvider, child) {
        final List<JourneyModel> topJourneys = exploreProvider.topJourneys;
        final List<GuideModel> bestGuides = exploreProvider.bestGuides;
        final List<ExperienceModel> topExperiences = exploreProvider.topExperiences;

        final List<JourneyModel> searchJourneys = exploreProvider.searchJourneys;
        final List<GuideModel> searchGuides = exploreProvider.searchGuides;
        final List<ExperienceModel> searchExperiences = exploreProvider.searchExperiences;


        return Scaffold(

          backgroundColor: Colors.grey[100],
          body: SafeArea(
            child: exploreProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            "assets/images/013.png",
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Container(
                            height: 220,
                            color: Colors.black.withOpacity(0.2),
                          ),
                          const Positioned(
                            left: 20,
                            top: 40,
                            child: Text(
                              "Explore",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Positioned(
                            right: 20,
                            top: 40,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Da Nang",
                                  style: TextStyle(color: Colors.white),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.cloud, color: Colors.white, size: 20),
                                    SizedBox(width: 5),
                                    const Text(
                                      "26°C",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 20,
                            right: 20,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: TextField(
                                controller: _searchController,
                                decoration: const InputDecoration(
                                  icon: Icon(Icons.search),
                                  hintText: "Hi, where do you want to explore?",
                                  border: InputBorder.none,
                                ),
                                onSubmitted: _onSearch,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      if (exploreProvider.error != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Error: ${exploreProvider.error}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        )
                      else if (searchJourneys.isNotEmpty || searchGuides.isNotEmpty || searchExperiences.isNotEmpty)
                        ...[
                          _buildTitle("Search Results"),

                          if (searchJourneys.isNotEmpty) ...[
                            _buildTitle("Journeys"),

                            SizedBox(
                              height: 220,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                itemCount: searchJourneys.length,
                                itemBuilder: (context, index) {
                                  final journey = searchJourneys[index];
                                  return _buildJourneyCard(
                                    journey.mainImg,
                                    journey.title,
                                    "\$${journey.likes}.00",
                                    () => _navigateToPostDetail(journey),
                                  );
                                },
                              ),
                            ),
                          ],
                          if (searchGuides.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            _buildTitle("Guides"),
                            const SizedBox(height: 10),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: GridView.builder(
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 15,
                                  childAspectRatio: 0.8,
                                ),
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: searchGuides.length > 8 ? 8 : searchGuides.length,
                                itemBuilder: (context, index) {
                                  final guide = searchGuides[index];
                                  return _buildGuideCard(guide.image, guide.name, guide.location);
                                },
                              ),
                            ),
                          ],
                          if (searchExperiences.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            _buildTitle("Experiences"),


                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: GridView.builder(
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 15,
                                  childAspectRatio: 0.8,
                                ),
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: searchExperiences.length > 6 ? 6 : searchExperiences.length,
                                itemBuilder: (context, index) {
                                  final experience = searchExperiences[index];
                                  return _buildExperienceCard(
                                    experience.image,
                                    experience.title,
                                    experience.location,
                                  );
                                },
                              ),
                            ),
                          ],
                          const SizedBox(height: 30),
                        ]
                      else ...[
                        _buildTitle("Top Journeys"),
                        SizedBox(
                          height: 220,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: topJourneys.length,
                            itemBuilder: (context, index) {
                              final journey = topJourneys[index];
                              return _buildJourneyCard(
                                journey.mainImg,
                                journey.title,
                                "\$${journey.likes}.00",
                                () => _navigateToPostDetail(journey),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildTitle("Best Guides"),

                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                              childAspectRatio: 0.8,
                            ),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: bestGuides.length > 8 ? 8 : bestGuides.length,
                            itemBuilder: (context, index) {
                              final guide = bestGuides[index];
                              return _buildGuideCard(guide.image, guide.name, guide.location);
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildTitle("Top Experiences"),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                              childAspectRatio: 0.8,
                            ),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: topExperiences.length > 6 ? 6 : topExperiences.length,
                            itemBuilder: (context, index) {
                              final experience = topExperiences[index];
                              return _buildExperienceCard(
                                experience.image,
                                experience.title,
                                experience.location,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                      ]

                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildJourneyCard(String image, String title, String price, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                child: Image.asset(
                  image,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  price,
                  style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGuideCard(String image, String name, String location) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, size: 14, color: Colors.teal),
              Text(location, style: const TextStyle(fontSize: 12))
            ],
          )
        ],
      ),
    );
  }

  Widget _buildExperienceCard(String image, String title, String location) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            image,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.black.withOpacity(0.3),
          ),
        ),
        Positioned(
          bottom: 10,
          left: 10,
          right: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.white, size: 14),
                  Text(location, style: const TextStyle(color: Colors.white, fontSize: 12))
                ],
              )
            ],
          ),
        )
      ],
    );
  }

  List<JourneyModel> _getDefaultJourneys() {
    return [
      JourneyModel(
        id: 'explore_1',
        title: 'Da Nang - Ba Na - Hoi An',
        location: 'Da Nang',
        country: 'Vietnam',
        date: DateTime(2020, 5, 1),
        mainImg: 'assets/images/001.png',
        sideImg1: 'assets/images/001.png',
        sideImg2: 'assets/images/001.png',
        remainingImages: 0,
        userId: 'user_2',
        likes: 450,
        createdAt: DateTime(2020, 5, 1),
      ),
      JourneyModel(
        id: 'explore_2',
        title: 'Thailand',
        location: 'Bangkok',
        country: 'Thailand',
        date: DateTime(2020, 6, 1),
        mainImg: 'assets/images/002.png',
        sideImg1: 'assets/images/002.png',
        sideImg2: 'assets/images/002.png',
        remainingImages: 0,
        userId: 'user_3',
        likes: 320,
        createdAt: DateTime(2020, 6, 1),
      ),
      JourneyModel(
        id: 'explore_3',
        title: 'Ha Long Bay Adventure',
        location: 'Ha Long',
        country: 'Vietnam',
        date: DateTime(2020, 7, 1),
        mainImg: 'assets/images/003.png',
        sideImg1: 'assets/images/003.png',
        sideImg2: 'assets/images/003.png',
        remainingImages: 0,
        userId: 'user_4',
        likes: 280,
        createdAt: DateTime(2020, 7, 1),
      ),
      JourneyModel(
        id: 'explore_4',
        title: 'Hoi An Ancient Town',
        location: 'Hoi An',
        country: 'Vietnam',
        date: DateTime(2020, 8, 1),
        mainImg: 'assets/images/004.png',
        sideImg1: 'assets/images/004.png',
        sideImg2: 'assets/images/004.png',
        remainingImages: 0,
        userId: 'user_5',
        likes: 510,
        createdAt: DateTime(2020, 8, 1),
      ),
      JourneyModel(
        id: 'explore_5',
        title: 'Sapa Trekking',
        location: 'Sapa',
        country: 'Vietnam',
        date: DateTime(2020, 9, 1),
        mainImg: 'assets/images/005.png',
        sideImg1: 'assets/images/005.png',
        sideImg2: 'assets/images/005.png',
        remainingImages: 0,
        userId: 'user_6',
        likes: 195,
        createdAt: DateTime(2020, 9, 1),
      ),
    ];
  }

  List<GuideModel> _getDefaultGuides() {
    return [
      GuideModel(id: 'guide_1', name: 'Tuan Tran', location: 'Da Nang, Vietnam', image: 'assets/images/014.png', rating: 4.8, trips: 120),
      GuideModel(id: 'guide_2', name: 'Emmy', location: 'Hanoi, Vietnam', image: 'assets/images/015.png', rating: 4.9, trips: 85),
      GuideModel(id: 'guide_3', name: 'Linh Hana', location: 'Da Nang, Vietnam', image: 'assets/images/016.png', rating: 4.7, trips: 65),
      GuideModel(id: 'guide_4', name: 'Khai Ho', location: 'Ho Chi Minh, Vietnam', image: 'assets/images/017.png', rating: 4.6, trips: 95),
      GuideModel(id: 'guide_5', name: 'Anna Kim', location: 'Seoul, Korea', image: 'assets/images/018.png', rating: 4.9, trips: 150),
      GuideModel(id: 'guide_6', name: 'Raj Patel', location: 'Bangkok, Thailand', image: 'assets/images/019.png', rating: 4.5, trips: 70),
      GuideModel(id: 'guide_7', name: 'Maria Lopez', location: 'Manila, Philippines', image: 'assets/images/020.png', rating: 4.8, trips: 110),
      GuideModel(id: 'guide_8', name: 'John Lee', location: 'Singapore', image: 'assets/images/021.png', rating: 4.7, trips: 90),
    ];
  }

  List<ExperienceModel> _getDefaultExperiences() {
    return [
      ExperienceModel(id: 'exp_1', title: '2 Hour Bicycle Tour', location: 'Hoi An, Vietnam', image: 'assets/images/hoian.png', price: 25, rating: 4.8, reviews: 120),
      ExperienceModel(id: 'exp_2', title: '1 day at Bana Hill', location: 'Bana, Vietnam', image: 'assets/images/image.png', price: 50, rating: 4.5, reviews: 85),
      ExperienceModel(id: 'exp_3', title: 'Cooking Class', location: 'Hanoi, Vietnam', image: 'assets/images/022.png', price: 35, rating: 4.9, reviews: 200),
      ExperienceModel(id: 'exp_4', title: 'Night Market Tour', location: 'Ho Chi Minh', image: 'assets/images/023.png', price: 20, rating: 4.6, reviews: 65),
      ExperienceModel(id: 'exp_5', title: 'Boat Trip', location: 'Ha Long Bay', image: 'assets/images/024.png', price: 45, rating: 4.7, reviews: 150),
    ];
  }
}
