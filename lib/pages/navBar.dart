import 'package:flutter/material.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text("data"),
            accountEmail: const Text("gmail.com"),
            currentAccountPicture: CircleAvatar(
              child: ClipOval(
                child: Image.asset('lib/assets/images/person.jpg'),
              ),
            ),
            decoration: const BoxDecoration(
              color: Colors.pink,
              image: DecorationImage(
                image: AssetImage("lib/assets/images/back.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.file_upload),
            title: const Text("upload shot "),
            onTap: () => print("upload tapped "),
          ),
          ListTile(
            leading: const Icon(Icons.line_axis),
            title: const Text("status"),
            onTap: () => print("status tapped "),
          ),
          ListTile(
            leading: const Icon(Icons.share),
            title: const Text("share  "),
            onTap: () => print("share tapped "),
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text(" notifications  "),
            onTap: () => print(" notifications tapped "),
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("settings"),
            onTap: () => print("ssettings tapped "),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("logout "),
            onTap: () => print("logout tapped "),
          ),
        ],
      ),
    );
  }
}
