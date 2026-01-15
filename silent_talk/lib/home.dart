import 'package:flutter/material.dart';

void main() {
  runApp(const Facebook());
}

class Facebook extends StatelessWidget {
  const Facebook({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: const FacebookHomePage(title: "facebook"),
    );
  }
}

class FacebookHomePage extends StatefulWidget {
  const FacebookHomePage({super.key, required this.title});
  final String title;

  @override
  State<FacebookHomePage> createState() => _FacebookHomePageState();
}

class _FacebookHomePageState extends State<FacebookHomePage> {
  int _selectedBottomIndex = 0;
  int _selectedTopIconIndex = 0;

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      const FeedScreen(),
      const Center(child: Text("Profile page\nComing soon", style: TextStyle(fontSize: 24))),
      const Center(child: Text("Friends / People page\nComing soon", style: TextStyle(fontSize: 24))),
      const NotificationsScreen(),
      const Center(child: Text("Menu page\nComing soon", style: TextStyle(fontSize: 24))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "facebook",
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.2,
          ),
        ),
        actions: [
          _buildTopIcon(Icons.home, 0),
          _buildTopIcon(Icons.ondemand_video, 1),
          _buildTopIcon(Icons.people, 2),
          _buildTopIcon(Icons.notifications, 3),
          _buildTopIcon(Icons.menu, 4),
        ],
      ),

      body: IndexedStack(
        index: _selectedTopIconIndex,
        children: _screens,
      ),

    );
  }

  Widget _buildTopIcon(IconData icon, int index) {
    final bool isSelected = _selectedTopIconIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: IconButton(
        icon: Icon(
          icon,
          color: isSelected ? const Color(0xFF1877F2) : Colors.black87,
          size: 28,
        ),
        onPressed: () {
          setState(() {
            _selectedTopIconIndex = index;
          });
        },
      ),
    );
  }
}

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: const AssetImage('assets/images/wallpaper.jpg'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: const Text(
                      "What's on your mind?",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.photo_camera, color: Colors.green),
                ),
              ],
            ),
          ),

          // Stories
          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              children: const [
                SizedBox(width: 4),
                StoryCard(),
                StoryCard(),
                StoryCard(),
                StoryCard(),
                StoryCard(),
              ],
            ),
          ),

          const Divider(height: 10, thickness: 10, color: Color(0xFFe4e6eb)),

          const PostCard(),
          const PostCard(),

          const SizedBox(height: 120),
        ],
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.blue.shade700, Colors.blue.shade300],
        ),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              'assets/images/wallpaper.jpg',
              fit: BoxFit.cover,
              height: double.infinity,
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: const Color(0xFF1877F2),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: const CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/images/wallpaper.jpg'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/images/you.jpg'),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Positive Thoughts",
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                    Text(
                      "18h · 🌍",
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.close)),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text("This is my first post pleas..... see more"),
          ),
          Image.asset(
            'assets/images/cover.jpg',
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.thumb_up_alt_outlined, size: 20),
                    const SizedBox(width: 6),
                    const Text("Like"),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.mode_comment_outlined, size: 20),
                    const SizedBox(width: 6),
                    const Text("Comment"),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.share_outlined, size: 20),
                    const SizedBox(width: 6),
                    const Text("Share"),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
        ],
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: List.generate(10, (index) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundImage: AssetImage('assets/images/wallpaper.jpg'),
          ),
          title: const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Sarah Ali ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: "reacted to your post · "),
                TextSpan(
                  text: "2h",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          trailing: const Icon(Icons.more_horiz),
          contentPadding: const EdgeInsets.symmetric(vertical: 4),
        );
      }),
    );
  }
}