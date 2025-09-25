import 'package:flutter/material.dart';
import 'login_page.dart';

class DashboardSidebar extends StatefulWidget {
  final String fullName;
  const DashboardSidebar({super.key, required this.fullName});

  @override
  State<DashboardSidebar> createState() => _DashboardSidebarState();
}

class _DashboardSidebarState extends State<DashboardSidebar> {
  int _selectedIndex = 0;

  Widget _getContent() {
    switch (_selectedIndex) {
      case 0:
        return Center(child: Text('Halo, ${widget.fullName} 👋'));
      case 1:
        return const Center(child: Text("Tugas"));
      case 2:
        return const Center(child: Text("Profil"));
      default:
        return const Center(child: Text("Menu lain"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard (Sidebar)"),
        actions: [
          IconButton(
            icon: const CircleAvatar(child: Icon(Icons.person, size: 18)),
            onPressed: () {},
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.fullName),
              accountEmail: const Text("gheysar2abyan@gmail.com"),
              currentAccountPicture:
                  const CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Tugas'),
              selected: _selectedIndex == 1,
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.pop(context);
              },
            ),
            ListTile( 
              leading: const Icon(Icons.person),
              title: const Text('Profil'),
              selected: _selectedIndex == 2,
              onTap: () {
                setState(() => _selectedIndex = 2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: _getContent(),
    );
  }
}
