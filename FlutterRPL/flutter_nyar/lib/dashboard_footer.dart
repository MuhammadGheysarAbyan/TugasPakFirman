import 'package:flutter/material.dart';
import 'login_page.dart';

class DashboardFooter extends StatefulWidget {
  final String fullName;
  const DashboardFooter({super.key, required this.fullName});

  @override
  State<DashboardFooter> createState() => _DashboardFooterState();
}

class _DashboardFooterState extends State<DashboardFooter> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      Center(child: Text('Halo, ${widget.fullName} 👋')),
      const Center(child: Text("Tugas")),
      const Center(child: Text("Profil")),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard (Footer)"),
        actions: [
          IconButton(
            icon: const CircleAvatar(child: Icon(Icons.person, size: 18)),
            onPressed: () {},
          )
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Tugas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
