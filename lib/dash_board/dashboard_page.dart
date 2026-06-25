import 'package:flutter/material.dart';
import 'package:urbanclap/dash_pages/bookings/bookings_page.dart';
import 'package:urbanclap/dash_pages/home/home_page.dart';
import 'package:urbanclap/dash_pages/offers/offers_page.dart';
import 'package:urbanclap/dash_pages/profile_page_dash.dart';
import 'package:urbanclap/global_functions/global_functions.dart';
import 'package:urbanclap/theme.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;
 
  final List<Widget> _pages = [
    HomePage(),
    BookingsPage(),
    OffersPage(),
    ProfilePageDash()
  ];



  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Dashboard'),
      //   backgroundColor: MyTheme.logoColorTheme,
      // ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: MyTheme.logoColorTheme,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: 'Offers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
