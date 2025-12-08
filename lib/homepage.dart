// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_3/app_drawwer.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  get width => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 190, 63, 118),
        title: const Text("khuy"),
      ),
      body: Column(
        children: [
          const Text("HomePage"),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
            child: const Text("app_drawwer"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/context');
            },
            child: const Text("developer"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/user');
            },
            child: const Text("product_page"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/changecolor');
            },
            child: const Text("nav"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/imageslider');
            },
            child: const Text("Imageslider'"),
          ),

          Container(
            width: 200, // ຄວາມກວ້າງ
            height: 200, // ຄວາມສູງ
            decoration: BoxDecoration(
              color: Colors.grey[200], // ສີພື້ນຫຼັງ (ປ່ຽນໄດ້)
              borderRadius: BorderRadius.circular(10), // ເຮັດໃຫ້ຂອບໂຄ້ງ
            ),
            child: Image.asset(
              'asset/images/Ronado1.jpg',
              fit: BoxFit.cover, // ປັບໃຫ້ຮູບເຕັມ container
            ),
          ),
        ],
      ),
    );
  }
}
