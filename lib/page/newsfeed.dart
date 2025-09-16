import 'package:facebook/model/story_model.dart';
import 'package:facebook/widget/createpost.dart';
import 'package:facebook/widget/story_list.dart';
import 'package:flutter/material.dart';

// Example usage in your main widget
class MyDayExample extends StatefulWidget {
  @override
  _MyDayExampleState createState() => _MyDayExampleState();
}

class _MyDayExampleState extends State<MyDayExample> {
  List<StoryModel> stories = [
    StoryModel(
      id: '1',
      userName: 'John Doe',
      profileImagePath: 'assets/profile/prof1.jpg',
      storyImagePath: 'assets/myday/myday1.jpg',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    StoryModel(
      id: '2',
      userName: 'Jane Smith',
      profileImagePath: 'assets/profile/prof2.jpg',
      storyImagePath: 'assets/myday/myday2.jpg',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isViewed: true,
    ),
    StoryModel(
      id: '3',
      userName: 'Mike Johnson',
      profileImagePath: 'assets/profile/prof3.jpg',
      storyImagePath: 'assets/myday/myday4.jpg',
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Image.asset('assets/icon/logo.png', height: 80),
        backgroundColor: Colors.white,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          DrawerButton(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Createpost(),

            StoriesList(
              stories: stories,
              onStoryTap: (story) {
                // Handle story tap - mark as viewed
                setState(() {
                  final index = stories.indexWhere((s) => s.id == story.id);
                  if (index != -1) {
                    stories[index] = story.copyWith(isViewed: true);
                  }
                });

                // Navigate to story viewer or show dialog
                _showStoryDialog(story);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showStoryDialog(StoryModel story) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(story.storyImagePath),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          image: DecorationImage(
                            image: AssetImage(story.profileImagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            story.userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            story.timeAgo,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
