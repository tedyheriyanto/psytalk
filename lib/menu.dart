import 'package:flutter/material.dart';
import 'package:test/onboardcheck.dart';
import 'package:test/pages/artikel.dart';
import 'package:test/pages/chatbot.dart';
import 'package:test/pages/home.dart';
import 'package:test/pages/profile.dart';
import 'package:test/pages/tweets.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int page = 0;
  List pageoptions = [
    Home(),
    Artikel(),
    IntroCheck(),
    TweetsPage(),
    Chatbot(),
    ProfilPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageoptions[page],
      bottomNavigationBar: BottomNavigationBar(
          iconSize: 22.0,
          unselectedFontSize: 14,
          selectedFontSize: 15,
          onTap: (index) {
            setState(() {
              page = index;
            });
          },
          selectedItemColor: Color(0xFF6CB28E),
          unselectedItemColor: Colors.grey[700],
          currentIndex: page,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home\n',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore),
              label: 'Article\n',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Stress\nCheck',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.forum),
              label: 'Room\n Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Chatbot\n',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle),
              label: 'Profile\n',
            ),
          ],
          type: BottomNavigationBarType.fixed),
    );
  }
}
