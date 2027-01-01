import 'package:flutter/material.dart';

class Hasil extends StatelessWidget {
  final int _totalScore;
  final VoidCallback checkUlang;

  const Hasil(this._totalScore, this.checkUlang, {Key? key}) : super(key: key);

  String get _hasilScore {
    if (_totalScore <= 14) {
      return "Normal";
    } else if (_totalScore <= 18) {
      return "Ringan";
    } else if (_totalScore <= 25) {
      return "Sedang";
    } else if (_totalScore <= 33) {
      return "Parah";
    } else {
      return "Sangat Parah";
    }
  }

  String get _analisis {
    if (_totalScore <= 14) {
      return "Kamu berada pada level stress normal. Tidak ada yang perlu dikhawatirkan, Anda mengalami gejala stres yang wajar dan normal. Anda akan tetap menjalani dan menyelesaikan masalah yang anda hadapi dengan baik.";
    } else if (_totalScore <= 18) {
      return "Kamu berada pada level stress ringan. Aktivitas sehari-hari Anda mulai terganggu, adanya berbagai emosi negatif yang muncul seperti sedih, kecewa, marah dan emosi negatif lainnya. Anda mulai mengalami perubahan fisik dimana badan Anda mudah lesu atau tidak bertenaga, jantung berdebar dan otot menegang serta memberikan efek samping yang tidak nyaman pada tubuh Anda. Hal-hal yang bisa Anda lakukan yaitu:\na. Lebih banyak mendekatkan diri kepada Tuhan YME;\nb. Mencoba berpikir logis, mencari penyebab timbulnya permasalahan dan berusaha menyelesaikannya sendiri tanpa bantuan orang lain;\nc. Fokus pada pemecahan masalah (“Apa yang harus saya lakukan?”, “Bagaimana mengatasi hal ini?”, dst);\nd. Menceritakan permasalahan Anda pada orang yang Anda percayai;\ne. Tidur yang cukup;\nf. Olahraga.\nNamun, jika Anda ingin mengkonsultasikan permasalahan ini lebih lanjut, Anda dapat menghubungi dan meminta bantuan pihak psikolog.";
    } else if (_totalScore <= 25) {
      return "Kamu berada pada level stress sedang. Anda mengalami kesulitan tidur atau yang kerap di kenal insomnia. Hal ini terjadi, dikarenakan Anda tidak mampu mengatasi permasalahan Anda sehingga emosi negatif terus bermunculan hingga akhirnya menjadi semakin tidak terkendali. Apabila hal ini dibiarkan, akan timbul permasalahan yang berhubungan dengan gangguan pada kondisi fisik anda, seperti gangguan pencernaan, dll. Hal-hal yang bisa Anda lakukan yaitu:\na. Lebih banyak mendekatkan diri kepada Tuhan YME\nb. Menceritakan permasalahan anda pada orang yang anda percayai\nc. Mengkonsultasikan/membicarakan permasalahan ini lebih lanjut, dengan menghubungi dan meminta bantuan pihak psikolog.";
    } else if (_totalScore <= 33) {
      return "Kamu berada pada level stress parah. Emosi negatif sering kali muncul tanpa Anda sadari sehingga membuat Anda sulit untuk fokus pada suatu hal. Anda mulai tidak dapat berpikir jernih dan mengalami putus asa. Anda sudah tidak tahu harus melakukan apa untuk mengatasi permasalahan tersebut. Bila tidak segera ditangani, dikhawatirkan Anda akan mengalami gejala stres yang justru makin parah dan mengganggu aktivitas harian Anda, sangat disarankan untuk lebih banyak mendekatkan diri kepada Tuhan YME dan mengkonsultasikan/membicarakan permasalahan ini lebih lanjut kepada psikolog/psikiater.";
    } else {
      return "Kamu berada pada level stress sangat parah. Anda mulai menarik diri dari kehidupan sosial, tidak dapat melakukan aktivitas harian dengan baik, dan merasa tidak tahu harus berbuat apa. Hari demi hari Anda rasakan semakin memburuk. Anda sangat disarankan untuk lebih banyak mendekatkan diri kepada Tuhan YME dan mengkonsultasikan/membicarakan permasalahan ini lebih lanjut, dengan meminta bantuan pihak psikolog/psikiater.";
    }
  }

  String get _jawabScore {
    return _totalScore.clamp(0, 42).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 30, bottom: 20),
            child: Center(
              child: Text(
                'Hasil Test Kamu',
                style: TextStyle(
                  fontSize: 30,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4B636F),
                ),
              ),
            ),
          ),
          const Center(
            child: Text(
              'Score:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w300,
                color: Color(0xFF263238),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              '$_jawabScore / 42',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w500,
                color: Color(0xFF61747D),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Card(
              color: const Color(0xFF77ADC6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 15, bottom: 5),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: const Center(
                        child: Text(
                          'Level:',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                        child: Text(
                          _hasilScore,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 17, right: 17, bottom: 20, top: 20),
            child: Center(
              child: Text(
                'Skor ini diukur menggunakan Depression Anxiety Stress Scale 42 (DASS 42) oleh Lovibond & Lovibond (1995)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w300,
                  color: Color(0xFF818181),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Center(
              child: Text(
                _analisis,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF455A64),
                  height: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              backgroundColor: const Color(0xFF77ADC6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: checkUlang,
            child: const Text(
              'Cek Ulang',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 130),
        ],
      ),
    );
  }
}
