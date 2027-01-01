import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:test/login.dart';

class IntroScreen extends StatelessWidget {
  final pageDecoration = PageDecoration(
    imagePadding: const EdgeInsets.only(top: 80, bottom: 20),
    titleTextStyle: const PageDecoration().titleTextStyle.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: Colors.blueGrey[700],
        fontFamily: "Roboto"),
    bodyTextStyle: const PageDecoration().bodyTextStyle.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w300,
        color: Colors.blueGrey[700],
        fontFamily: "Roboto"),
  );

  List<PageViewModel> getPages() {
    return [
      PageViewModel(
          image: Center(
            child: Image.asset("assets/images/onboarding1.png", height: 240.0),
          ),
          title: "Meringankan permasalahan hidup kamu sementara",
          body:
              "Lepaskan masalah hidup kamu dengan menceritakannya melalui fitur chat room dan bagikan emosi kamu dengan lingkungan yang mendukung",
          decoration: pageDecoration),
      PageViewModel(
          image: Center(
            child: Image.asset("assets/images/onboarding2.png", height: 240.0),
          ),
          title: "Ketahui tingkat stres kamu",
          body:
              "Semua kekhawatiran kamu bisa diukur kapan saja, di mana saja dan langsung keluar hasilnya",
          decoration: pageDecoration),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: true, // Otomatis memberi jarak aman dari tombol navigasi HP
        child: IntroductionScreen(
          globalBackgroundColor: Colors.white,
          pages: getPages(),
          showNextButton: false,
          // Mengangkat bullet dan tombol Selesai lebih ke atas
          controlsMargin:
              const EdgeInsets.only(bottom: 24, left: 16, right: 16),
          done: const Text(
            "Selesai",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          dotsDecorator: DotsDecorator(
            size: const Size.square(9.0),
            activeSize: const Size(20.0, 9.0),
            activeColor: Colors.blueGrey[700],
            color: Colors.black26,
            spacing: const EdgeInsets.symmetric(horizontal: 4.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
          onDone: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return NavigationPage();
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
