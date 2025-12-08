import 'package:flutter/material.dart';

class Instagram extends StatefulWidget {
  const Instagram({super.key});

  @override
  State<Instagram> createState() => _InstagramLikeCardState();
}

class _InstagramLikeCardState extends State<Instagram> {
  final List<String> images = [
    'assets/jpg/1.jpg',
    'assets/jpg/2.jpg',
    'assets/jpg/3.jpg',
    'assets/jpg/4.jpg',
    'assets/jpg/5.jpg',
  ];

  int currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _autoSlide();
  }

  void _autoSlide() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      while (mounted) {
        await Future.delayed(const Duration(seconds: 3));
        if (_pageController.hasClients) {
          int nextPage = currentIndex + 1;
          if (nextPage >= images.length) nextPage = 0;
          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          width: 390,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: const CircleAvatar(
                  backgroundImage: AssetImage('asset/1.jpg'),
                ),
                title: Row(
                  children: const [
                    Text(
                      'MasterPuN',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.verified, color: Colors.blue, size: 16),
                  ],
                ),
                trailing: const Icon(Icons.more_vert, color: Colors.white),
              ),

              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: images.length,
                      onPageChanged: (index) {
                        setState(() => currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(0),
                          child: Image.asset(images[index], fit: BoxFit.cover),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    bottom: 8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        images.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: currentIndex == index ? 8 : 6,
                          height: currentIndex == index ? 8 : 6,
                          decoration: BoxDecoration(
                            color: currentIndex == index
                                ? Colors.white
                                : Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 10,
                ),
                child: Row(
                  children: const [
                    Icon(Icons.favorite, color: Colors.red, size: 28),
                    SizedBox(width: 12),
                    Icon(
                      Icons.mode_comment_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.send_outlined, color: Colors.white, size: 28),
                    Spacer(),
                    Icon(Icons.bookmark_border, color: Colors.white, size: 28),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '120 likes',
                  style: TextStyle(
                    color: Color.fromARGB(255, 153, 46, 46),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.white),
                    children: [
                      TextSpan(
                        text: 'MasterPuN: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: 'phuak hia'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 6),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'View all 10 comments',

                  style: TextStyle(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 6),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '10 days ago',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
