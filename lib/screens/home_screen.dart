import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  // Dynamic AppBar title: one entry per tab, same order as the pages/items.
  final List<String> _appBarTitles = [
    'BConnect',
    'Friends',
    'Notifications',
    'Profile',
  ];

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        shadowColor: appTextWhite,
        elevation: 2,
        title: CustomText(
          text: _appBarTitles[_selectedIndex],
          fontSize: 25.sp,
          color: appPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
        children: const [
          NewsFeedScreen(),
          _SimplePage(
            icon: Icons.people,
            title: 'Friends',
            subtitle: 'Find and connect with people on BConnect!',
          ),
          NotificationScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // needed for more than 3 items
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: appPrimary,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

/// Simple centered page used for the tabs that don't have a full screen yet.
class _SimplePage extends StatelessWidget {
  const _SimplePage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 100.sp, color: appPrimary),
          SizedBox(height: 10.h),
          CustomText(
            text: title,
            fontSize: 20.sp,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          CustomText(text: subtitle, fontSize: 14.sp, color: Colors.black),
        ],
      ),
    );
  }
}