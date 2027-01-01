import 'package:flutter/material.dart';
import 'pertanyaan.dart';
import 'jawaban.dart';

class Kuis extends StatelessWidget {
  final List<Map<String, Object>> pertanyaan;
  final int pertanyaanIndex;
  final Function(int) klikJawaban;

  const Kuis({
    Key? key,
    required this.pertanyaan,
    required this.pertanyaanIndex,
    required this.klikJawaban,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentPertanyaan = pertanyaan[pertanyaanIndex];
    final daftarJawaban =
        currentPertanyaan['teksJawaban'] as List<Map<String, Object>>;

    return Column(
      children: <Widget>[
        Pertanyaan(
          currentPertanyaan['teksPertanyaan'] as String,
          currentPertanyaan['teksProgress'] as String,
          currentPertanyaan['teksIndicator'] as double,
        ),
        ...daftarJawaban.map((teksJawaban) {
          return Jawaban(
            () => klikJawaban(teksJawaban['score'] as int),
            teksJawaban['teks'] as String,
          );
        }).toList(),
      ],
    );
  }
}
