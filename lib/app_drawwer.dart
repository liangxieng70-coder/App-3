import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text("xieng"),
            accountEmail: Text("xieng@Gemil.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 74, 12, 217),
              child: FlutterLogo(size: 40.0),
            ),
          ),
          // Home Menu
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home: ໜ້າເລີ່ມຕົ້ນ'),
            onTap: () {
              Navigator.pop(context); // ปิด Drawer
              Navigator.pushReplacementNamed(context, '/'); // ไปหน้า Home
            },
          ),
          // Product Menu
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Product: ສະແດງສິນຄ້າ'),
            onTap: () {
              Navigator.pop(context); // ปิด Drawer
              Navigator.pushReplacementNamed(
                context,
                '/product',
              ); // ไปหน้า Product
            },
          ),
          // Developer Menu
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Developer: ຂໍ້ມູນນັກພັດທະນາ'),
            onTap: () {
              Navigator.pop(context); // ปิด Drawer
              Navigator.pushReplacementNamed(
                context,
                '/developer',
              ); // ไปหน้า Developer
            },
          ),
        ],
      ),
    );
  }
}
