import 'package:flutter/material.dart';
import 'package:test/hasil.dart';
import 'package:test/kuis.dart';

class Check extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return MyAppState();
  }
}

class MyAppState extends State {
  var _pertanyaanIndex = 0;
  var _totalScore = 0;
  void _klikJawaban(int score) {
    _totalScore += score;
    print('Total Score');
    setState(() {
      _pertanyaanIndex++;
    });
    print(_totalScore);
    if (_pertanyaanIndex < _pertanyaan.length) {
      print('Masih Ada Soal');
    } else {
      print('Soal Sudah dijawab semua');
    }
  }

  void checkUlang() {
    setState(() {
      _pertanyaanIndex = 0;
      _totalScore = 0;
    });
  }

  var _pertanyaan = [
    {
      'teksPertanyaan': 'Menjadi marah karena hal-hal kecil/sepele',
      'teksProgress': ' Pertanyaan 1/14',
      'teksIndicator': 0.0,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Cenderung bereaksi berlebihan pada suatu situasi',
      'teksProgress': ' Pertanyaan 2/14',
      'teksIndicator': 0.07,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Kesulitan untuk relaksasi/bersantai',
      'teksProgress': ' Pertanyaan 3/14',
      'teksIndicator': 0.14,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Mudah merasa kesal',
      'teksProgress': ' Pertanyaan 4/14',
      'teksIndicator': 0.21,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Merasa banyak menghabiskan energi karena cemas',
      'teksProgress': ' Pertanyaan 5/14',
      'teksIndicator': 0.28,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Tidak sabaran',
      'teksProgress': ' Pertanyaan 6/14',
      'teksIndicator': 0.35,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Mudah tersinggung',
      'teksProgress': ' Pertanyaan 7/14',
      'teksIndicator': 0.42,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Sulit untuk beristirahat',
      'teksProgress': ' Pertanyaan 8/14',
      'teksIndicator': 0.49,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Mudah marah',
      'teksProgress': ' Pertanyaan 9/14',
      'teksIndicator': 0.56,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan':
          'Kesulitan untuk tenang setelah sesuatu yang mengganggu',
      'teksProgress': ' Pertanyaan 10/14',
      'teksIndicator': 0.63,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan':
          'Sulit mentoleransi gangguan-gangguan terhadap hal yang sedang dilakukan',
      'teksProgress': ' Pertanyaan 11/14',
      'teksIndicator': 0.70,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Berada pada keadaan tegang',
      'teksProgress': ' Pertanyaan 12/14',
      'teksIndicator': 0.77,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan':
          'Tidak dapat memaklumi hal apapun yang menghalangi anda untuk menyelesaikan hal yang sedang Anda lakukan',
      'teksProgress': ' Pertanyaan 13/14',
      'teksIndicator': 0.84,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    },
    {
      'teksPertanyaan': 'Mudah gelisah',
      'teksProgress': ' Pertanyaan 14/14',
      'teksIndicator': 0.92,
      'teksJawaban': [
        {'teks': 'Tidak Pernah', 'score': 0},
        {'teks': 'Kadang-kadang', 'score': 1},
        {'teks': 'Sering', 'score': 2},
        {'teks': 'Hampir Setiap Saat', 'score': 3}
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4B636E),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF4B636E),
      ),
      body: SingleChildScrollView(
        child: _pertanyaanIndex < _pertanyaan.length
            ? Kuis(
                klikJawaban: _klikJawaban,
                pertanyaan: _pertanyaan,
                pertanyaanIndex: _pertanyaanIndex,
              )
            : Hasil(_totalScore, checkUlang),
      ),
    );
  }
}
