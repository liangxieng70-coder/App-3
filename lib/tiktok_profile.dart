// main.dart
// TikTok-style Flutter app with 3 vertical pages.
// How to use:
// 1. Create a new Flutter project (flutter create tiktok_clone)
// 2. Replace lib/main.dart with this file.
// 3. (Optional) Add your own images in assets and update pubspec.yaml, or use the network images provided.
// 4. Run: flutter run

import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TikTok-style App',
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: TikTokHome(),
    );
  }
}

class TikTokHome extends StatefulWidget {
  @override
  _TikTokHomeState createState() => _TikTokHomeState();
}

class _TikTokHomeState extends State<TikTokHome> {
  final PageController _pageController = PageController();

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/Ronaldo2.jpg',
      'title': 'ວິດີໂອ 1',
      'user': '@xienglien',
      'description': 'ຄຳອະທິບາຍງ່າຍໆ ຂອງວິດີໂອ 1',
    },
    {
      'image': 'assets/images/Ronaldo3.jpeg',
      'title': 'ວິດີໂອ 2',
      'user': '@creator',
      'description': 'ຄຳອະທິບາຍງ່າຍໆ ຂອງວິດີໂອ 2',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=60',
      'title': 'ວິດີໂອ 3',
      'user': '@artist',
      'description': 'ຄຳອະທິບາຍງ່າຍໆ ຂອງວິດີໂອ 3',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _pages.length,
        itemBuilder: (context, index) {
          final page = _pages[index];
          return VideoPage(
            imageUrl: page['image']!,
            title: page['title']!,
            username: page['user']!,
            description: page['description']!,
          );
        },
      ),
    );
  }
}

class VideoPage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String username;
  final String description;

  const VideoPage({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.username,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image (simulating video)
        Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Center(child: CircularProgressIndicator());
          },
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color.fromARGB(255, 33, 33, 33),
            child: Center(child: Icon(Icons.broken_image, size: 64)),
          ),
        ),

        // Gradient to make overlay text readable
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color.fromARGB(0, 0, 0, 0),
                Colors.black.withOpacity(0.0),
              ],
              stops: [0.1, 2.0],
            ),
          ),
        ),

        // Right-side buttons (like, comment, share)
        Positioned(
          right: 12,
          bottom: 120,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ActionButton(icon: Icons.favorite, label: '1.2K'),
              SizedBox(height: 18),
              _ActionButton(icon: Icons.chat_bubble, label: '256'),
              SizedBox(height: 18),
              _ActionButton(icon: Icons.reply, label: 'Share'),
              SizedBox(height: 18),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.grey[800]),
              ),
            ],
          ),
        ),

        // Bottom-left user info and description
        Positioned(
          left: 12,
          bottom: 36,
          right: 90,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.grey[800]),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          username,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 2),
                        Text(title, style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      '+ Follow',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      minimumSize: Size(64, 36),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(description, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),

        // Top bar (optional)
        Positioned(
          top: 40,
          left: 12,
          right: 12,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'For You',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.search),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(onPressed: () {}, icon: Icon(icon), iconSize: 32),
        SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
