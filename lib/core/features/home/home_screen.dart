import 'package:eldersafe_app/core/features/home/tabs/family_tab/family_tab.dart';
import 'package:eldersafe_app/core/features/home/tabs/history_tab/history_tab.dart';
import 'package:eldersafe_app/core/features/home/tabs/home_tab/home_tab.dart';
import 'package:eldersafe_app/core/features/home/tabs/settings_tab/setting_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  // مؤقتًا: كل تاب كلمة، هنستبدلها بالتابات الحقيقية بعدين
  final List<Widget> tabs = const [
    HomeTab(),
    HistoryTab(),
    FamilyTab(),
    SettingsTab()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: tabs[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time),
            label: 'السجل',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'العائلة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
}
}