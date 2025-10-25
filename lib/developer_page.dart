import 'package:flutter/material.dart';
import 'package:flutter_application_3/app_drawwer.dart';

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        title: Text("developer", style: TextStyle(fontSize: 25)),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network("assets/xieng.jpg", width: 500, height: 300),

          SizedBox(height: 30),
          Column(
            children: [
              Column(
                children: [
                  Text("ຊື່ ແລະ ນາມສະກຸນ: xieng  "),
                  SizedBox(height: 5),
                  Text("ລະຫັດນັກສຶກສາ: 10009696"),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.email),
                      Row(children: [Text("  Emeli: xieng99@gmail.com")]),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.phone),
                      Row(children: [Text("02096907062")]),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
