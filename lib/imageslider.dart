import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Imageslider extends StatefulWidget {
  const Imageslider({super.key});

  @override
  State<Imageslider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<Imageslider> {
  int currentIndex = 0;

  final List<String> images = [
    'assets/images/Ronaldo1.jpg',
    'assets/images/Ronaldo2.jpg',
    'assets/images/Ronaldo5.webp',
  ];
  List<bool> isliked = [false, false, false];
  void nextImage() {
    setState(() {
      if (currentIndex < images.length - 1) {
        currentIndex++;
      }
    });
  }

  void previousImage() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      }
    });
  }

  void toggleLike() {
    setState(() {
      isliked[currentIndex] = !isliked[currentIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F5FF),
      appBar: AppBar(
        title: const Text(
          'manchester united',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "No need for drama",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    images[currentIndex],
                    width: double.infinity,
                    height: 500,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // ❤ ปุ่มถูกใจ
                    IconButton(
                      onPressed: toggleLike,
                      icon: Icon(
                        isliked[currentIndex]
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isliked[currentIndex]
                            ? Colors.red
                            : Colors.black,
                        size: 30,
                      ),
                    ),
                    const Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.black,
                      size: 28,
                    ),
                    const Icon(Icons.repeat, color: Colors.black, size: 28),
                    const Icon(Icons.send, color: Colors.black, size: 28),
                    const Icon(
                      Icons.bookmark_border,
                      color: Colors.black,
                      size: 30,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: currentIndex > 0 ? previousImage : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text("Previous"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton.icon(
                      onPressed: currentIndex < images.length - 1
                          ? nextImage
                          : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text(
                        "Next",
                        style: TextStyle(
                          color: CupertinoColors.extraLightBackgroundGray,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
