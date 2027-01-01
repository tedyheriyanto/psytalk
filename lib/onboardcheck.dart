import 'package:flutter/material.dart';
import 'package:test/pages/check.dart';

class IntroCheck extends StatefulWidget {
  const IntroCheck({Key? key}) : super(key: key);

  @override
  _IntroCheckState createState() => _IntroCheckState();
}

class _IntroCheckState extends State<IntroCheck> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF557A8C),
      appBar: AppBar(
        elevation: 5,
        shadowColor: Colors.blueGrey,
        backgroundColor: const Color(0xFF557A8C),
        centerTitle: true,
        title: const Text(
          'Stress Check',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Roboto',
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: ListView(
        children: const <Widget>[
          Content(),
        ],
      ),
    );
  }
}

class Content extends StatelessWidget {
  const Content({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(20),
          child: const Text(
            'Kamu sedang merasa resah atau \n bingung tapi tidak tahu jawabannya?',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
          child: const Text(
            'Yuk coba quiz singkat berikut untuk mengukur tingkat stress yang sedang kamu rasakan :)',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontSize: 18,
            ),
          ),
        ),
        SizedBox(
          height: 200,
          child: Image.asset(
            "assets/images/onboarding3.png",
            alignment: Alignment.center,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          child: const Text(
            'Sudah Siap?',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontSize: 15,
            ),
          ),
        ),
        SizedBox(
          width: 140,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6CB28E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Yuk Mulai'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Check()),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
          child: const Text(
            'Pastikan kamu sedang dalam posisi yang nyaman, baca setiap pertanyaan dengan hati-hati dan jawablah dengan kesadaran penuh',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
