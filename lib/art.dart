import 'package:flutter/material.dart';

class Show extends StatefulWidget {
  @override
  _ShowState createState() => _ShowState();
}

class _ShowState extends State<Show> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF6CB28E),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 4),
              width: MediaQuery.of(context).size.width,
              child: ListTile(
                title: Text(
                  'Kurangi Stress, dengan Manajemen Handphone',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                      color: Color(0xFF37474F)),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Anggela Juniati via Psytalk',
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'October 8, 2020',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 95),
              child: Container(
                height: 200,
                child: Center(
                  child: Image.asset(
                    'assets/images/art11.png',
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 300),
                child: Container(
                  child: Text('freepik.com'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 130, bottom: 40),
              child: Container(
                padding: EdgeInsets.only(top: 200, left: 15, right: 15),
                child: Text(
                  '“Kita ini, lagi hidup di zaman Handphone di atas segalanya hahaha”\nGimana pada setuju gak? Penulis si sepakat banget sama kutipan itu. Bangun tidur, yang diliat Handphone (hp). Mau tidur, liat hp. Terus makan, mandi, bersih-bersih harus ditemenini hp. Sebegitu hebatnya dia (hp), sampai-sampai nggak sedikit orang yang stres gara-gara hp ntah karena notice yang masuk atau gara-gara isinya. Ternyata hp ini punya dua sisi, ada baiknya punya hp karena kebutuhan, dan buruknya punya hp karena bisa jadi beban. Nah, di sini penulis mencoba untuk pilih jalan tengah yaitu dengan punya hp sesuai kebutuhan, dan dapat mengurangi beban. Dengan beberapa trik berikut, semoga pembaca dapat mencoba dan berhasil ya!\n1)	 Atur Wallpaper dan Tema hp\nTrik pertama ini kelihatan remeh ya? Tapi ini merupakan trik yang cukup manjur loh. Karena dengan mengatur wallpaper dan tema hp yang kamu sukai, ini dapat menjadi penyemangat dan motivasi kamu. Bayangkan tiap hari kamu membuka hp, baik untuk urusan kerjaan atau sekolah/kampus, pasti mumet. Oleh karena itu, cukup dengan kembali ke menu awal dan melihat wallpaper atau tema hp kamu bakalan semangat lagi\n\n2)	Buat List Kerjaan/Kegiatan\nSeperti yang kita ketahui, hp punya keahlian yang sangat banyak termasuk mengatur jadwal harian. Hal ini akan mempermudah kamu untuk tetap produktif dalam keseharian mu. Jadi cobalah untuk list pekerjaan atau kegiatan yang akan dilakukan tiap harinya. Pekerjaan yang dilist misalnya berkaitan dengan tugas kuliah/sekolahmu, sedangkan kegiatan yang dilist misalnya berkaitan dengan membersihkan rumah atau sebagainya.\n\n3)	Biasakan hp mu rapi dan bersih\nAyo, siapa yang punya kebiasaan menimbun sampah di hp? Bayangkan aja sampah hp itu sama dengan sampah rumah tangga yang ditimbun di rumahmu. Aduh, pasti mengganggu sekali dan akan memicu nyamuk-nyamuk yang akan memakan darah mu, hahaha. Oke, jadi mulai manajemen hpmu dengan membersihkan dan membuang sampah-sampah itu. Nah, sampah yang dimaksud ini seperti roomchat yang berisi pesan-pesan yang kurang penting, lalu galeri yang penuh dengan foto-foto selfie yang kurang bermanfaat. Ayo biasa kan bersihkan hp mu! Selain rapi, itu akan meringankan beban memori hp mu.\n\n4)	Atur Mode Fokus\nAda beberapa hp andoid maupun ios yang sudah punya mode fokus ini. Mode ini sangat membantu! Jadi biasanya mode fokus ini terdiri dari mode kerja dan mode menyendiri. Jika kamu sudah mengaktifkan mode fokus ini, maka otomatis media sosial yang ada di hp mu menjadi off. Artinya sesuai dengan nama mode nya, maka kamu akan lebih fokus baik untuk bekerja maupun belajar ataupun punya waktu sendiri tanpa ada notice yang masuk.',
                  textAlign: TextAlign.justify,
                  style: TextStyle(height: 1.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Show2 extends StatefulWidget {
  @override
  _Show2State createState() => _Show2State();
}

class _Show2State extends State<Show2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF6CB28E),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 4),
              width: MediaQuery.of(context).size.width,
              child: ListTile(
                title: Text(
                  'Mengatasi Stress dengan Mindfulness',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                      color: Color(0xFF37474F)),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Rahma Fadhila via Psytalk',
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                      ),
                      child: Text(
                        'October 8, 2020',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 95),
              child: Container(
                height: 200,
                child: Center(
                  child: Image.asset(
                    'assets/images/art2.png',
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 300),
                child: Container(
                  child: Text('Photo by Motoki Tonn on Unsplash'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 130, bottom: 40),
              child: Container(
                padding: EdgeInsets.only(top: 200, left: 15, right: 15),
                child: Text(
                  'Dalam aktivitas keseharian, manusia yang hidup secara dinamis selalu merasa waktu 24 jam di bumi tidak cukup untuk menyelesaikan berbagai tugasnya dalam satu hari. Bangun tidur saja hal yang dilakukan pertama adalah cek email atau messanger apps untuk memastikan apakah ada tugas atau pekerjaan yang harus dikerjakan. Terkadang kepala dibuat pening seharian karena tenggat waktu yang sempit.\n\nBelum lagi bila secara personal manusia itu sendiri memiliki trauma masa kecil hingga dewasa. Hidupnya dipenuhi dengan kecemasan tentang ekspektasi banyak orang terhadap dirinya. Ia khawatir tentang gaji yang tak cukup, nilai yang tak sebanding dengan apa yang telah diperjuangkan, dan masih banyak hal yang menghantui bernama tuntutan.\n\nSegala hal yang mengejar dan menghantui pikiran seseorang pada akhirnya memuncak menjadi stress. Ketika stress mulai mendominasi, kita mulai merasa menderita. Kondisi mental yang menurun tentu berdampak pada hal yang kita kerjakan. Segalanya menjadi tidak menyenangkan dan mengkhawatirkan.\n\nKetika kita stress, kita mencoba mencari cara yang tepat untuk mengatasinya. Tanpa disadari, berdamai dengan jiwa dan emosi dapat dilakukan diri kita sendiri. Salah satu cara untuk berdamai dengan permasalahan tersebut adalah dengan mindfulness.\n\nMindfulness adalah bentuk kesadaran dan perhatian penuh kita terhadap apa yang terjadi di dalam diri dan sekitar pada saat ini. Kita menghadirkan tubuh dan pikiran pada saat ini, dengan sadar sepenuh-penuhnya apa yang sedang kita lakukan.\n\nFaktor yang menyebabkan kita stress adalah karena kita tidak mindful ketika mengerjakan sesuatu. Tubuh kita mengerjakan tugas, namun pikiran kita cemas memikirkan hal yang tak berkaitan dengan tugas tersebut—entah itu masa lalu, ekspektasi di media sosial, dan sebagainya. \n\nKita bisa rehat sejenak memberi waktu untuk diri kita menjalani hidup yang lebih mindful. Dalam kondisi ini, kita menyatukan tubuh dan pikiran kita, memberikan perhatian penuh pada apa yang terjadi saat ini. Dengan mindfulness ini, kita akan terbantu dalam mengolah cara pandang terhadap sesuatu. Pada akhirnya, kita dapat menurunkan stress bahkan mendamaikan kondisi jiwa.\n\nKarena itu ketika kita mindful, kita tidak bereaksi berlebihan terhadap apa pun yang terjadi di sekitar kita. Kita tidak mudah cemas dan marah. Tentu hal ini menjauhkan kita dari stress itu sendiri.\n\nMindfulness memang harus dilatih setiap hari, salah satunya dengan meditasi. Meditasi dapat dilakukan dengan duduk sambil mendengarkan musik yang menenangkan atau mendengar arahan lewat audio. Dalam meditasi, kita menyadari bahwa nafas kita masuk dengan perlahan, dan nafas kita keluar dengan perlahan. Ritme nafas tersebut memiliki dampak besar dalam menenangkan jiwa kita. Berlatih bernapas dengan mindful memberi sinyal pada tubuh dan batin bahwa kita di kondisi yang aman dan baik-baik saja.\n\nKegiatan mindful tak hanya meditasi. Tidak multitasking dalam melakukan pekerjaan juga menjadi salah satu bentuk mindfulness. Misalnya pada saat makan, kita menyadari bahwa kita sedang makan, kita sadari bahwa banyak hal yang perlu kita syukuri dari hadirnya makanan di depan kita.\n\nMindfulness membuat kita selalu mensyukuri segala hal yang terjadi dan juga segala hal yang kita jalani. Hal itu tentu akan menenangkan jiwa kita dan menjauhi pikiran untuk berpikir penuh terhadap hal yang memicu stress.\n\nBerkomunikasi dengan diri sendiri dengan kesadaran penuh membuat diri kita lebih mencintai diri kita. Bila stress menyerang dan kita tak menyempatkan diri untuk lebih mindful, stress dapat menguasai diri kita dan membuat diri kita lebih menderita. Beri hadiah berupa waktu kepada diri sendiri untuk menjalani hari dengan mindful atas rasa cinta. Dalam momen mindful, kita juga dapat melakukan self-talk bahwa segala hal akan baik-baik saja dan kita pantas untuk memiliki jiwa yang penuh kedamaian.\n\nSelamat mencoba!',
                  textAlign: TextAlign.justify,
                  style: TextStyle(height: 1.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Show3 extends StatefulWidget {
  @override
  _Show3State createState() => _Show3State();
}

class _Show3State extends State<Show3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF6CB28E),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 4),
              width: MediaQuery.of(context).size.width,
              child: ListTile(
                title: Text(
                  'Merawat Kesehatan Mental lewat Journaling',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 23,
                      color: Color(0xFF37474F)),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Rahma Fadhila via Psytalk',
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                      ),
                      child: Text(
                        'October 8, 2020',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 95),
              child: Container(
                height: 200,
                child: Center(
                  child: Image.asset(
                    'assets/images/art3.png',
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 300),
                child: Container(
                  child: Text('Photo by Motoki Tonn on Unsplash'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 130, bottom: 40),
              child: Container(
                padding: EdgeInsets.only(top: 200, left: 15, right: 15),
                child: Text(
                  'Sebagian dari kamu mungkin pernah menulis buku diary yang kamu simpan dengan baik agar tak dibaca orang lain. Diary menjadi tempat untukmu mengungkapkan perjuangan dan ketakutanmu tanpa khawatir akan penilaian orang lain. Setelah menuliskan semua pikiran dan perasaan dari kepala dan dituliskan di atas kertas, kamu akhirnya merasa masalahmu telah selesai dan kamu pun merasa lebih nyaman dari sebelumnya.\n\nMungkin sebagian dari kita sudah tidak menulis diary atau tidak pernah sama sekali. Tapi terdapat sebuah konsep dengan manfaat yang sama yang bernama journaling atau menulis jurnal. Caranya sesederhana menuliskan pikiran dan perasaanmu untuk memahaminya secara penuh. Jika kamu stress, cemas, atau depresi, menulis jurnal dapat menjadi salah satu bentuk healing. Hal tersebut dapat membantumu mengontrol emosi dan menyehatkan mentalmu.\n\nSalah satu cara untuk berdamai dengan berbagai emosi adalah menemukan cara yang sehat untuk mengekspresikan diri. Hal ini akan membuat jurnal menjadi perangkat yang menolongmu dalam memanajemen kesehatan mentalmu. Menulis jurnal dapat membantumu mengurangi stres.\n\nMenulis jurnal juga membantumu untuk mengontrol gejalanya dan memperbaiki suasana hatimu dengan:\n•	Menolongmu dalam mengetahui permasalahan dan kecemasan yang kamu alami.\n•	Mengetahui beberapa gejala hari demi hari agar kamu dapat mengenali pemicu gejala tersebut dan mempelajari cara terbaik untuk mengontrolnya\n•	Menjadi sebuah peluang bagi diri sendiri untuk melakukan positive self-talk dan mengidentifikasi pikiran dan tingkah laku negatif.\n\nSaat kamu memiliki masalah atau merasa stress, menulis jurnal dapat membantumu mengetahui apa penyebab dari stress dan kekhawatiran tersebut. Bila kamu telah mengetahui penyebabnya, kamu dapat merencanakan penyelesaian masalah tersebut hingga mengurangi rasa stress itu sendiri.\n\nMenulis jurnal merupakan salah satu habit yang baik untuk kesehatan mentalmu. Journaling tak hanya dilakukan ketika kamu mengalami permasalahan saja. Kamu dapat melakukannya setiap pagi setelah bangun tidur dengan menuliskan rasa syukurmu. Umumnya, kegiatan ini disebut dengan morning pages. Kamu juga dapat melakukannya pada malam hari sebelum tidur. Kamu dapat menuangkan keluh kesahmu dalam satu hari di jurnalmu. Biasanya, kegiatan ini disebut dengan brain dumps.\n\nSelain memperbaiki kesehatan mentalmu, journaling juga membuatmu lebih mengenali diri dan permasalahan yang ada dalam dirimu. Sehingga pada akhirnya, kamu dapat lebih fokus untuk berefleksi bahwa kamu perlu mencintai dirimu. Ketika journaling, kamu juga perlu untuk lebih relaks dan tenang. Kamu dapat menulis di tempat yang nyaman dan menyediakan waktu khusus untuk journaling. Hal tersebut akan menenangkan jiwamu dan dapat membuat segala aktivitasmu lebih mindful',
                  textAlign: TextAlign.justify,
                  style: TextStyle(height: 1.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Show4 extends StatefulWidget {
  @override
  _Show4State createState() => _Show4State();
}

class _Show4State extends State<Show4> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF6CB28E),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 4),
              width: MediaQuery.of(context).size.width,
              child: ListTile(
                title: Text(
                  'Seni Berpikir Anti Overthinking',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 23,
                      color: Color(0xFF37474F)),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'Sekar Aprilia Maharani via Psytalk',
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                      ),
                      child: Text(
                        'October 8, 2020',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(
                            0XFF455A64,
                          ),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 95),
              child: Container(
                height: 200,
                child: Center(
                  child: Image.asset(
                    'assets/images/art4.png',
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 300),
                child: Container(
                  child: Text('Sumber: pinterest.com'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 130, bottom: 40),
              child: Container(
                padding: EdgeInsets.only(top: 200, left: 15, right: 15),
                child: Text(
                  'Segala sesuatu yang berlebihan tidak akan mengandung konotasi positif, sekalipun berisi gagasan untuk makan sayur mayur dan buah-buahan. Konsep pengajaran “merasa cukup” semestinya tidak perlu diganggu gugat dengan dikurangi atau ditambahi. Ya begitu pula dalam penerapan seni berpikir, harus sesuai porsi~\n\nOverthinking bukan suatu konsep berpikir yang lahir begitu saja, melainkan dibentuk oleh akumulasi berbagai hal mulai dari pengalaman, buku bacaan, tontonan, orang sekitar, hingga lingkungan. Kuncinya dirimulah yang paling bertanggung jawab untuk mengizinkan pikiran itu terjadi. What you allow, is what will continue. Jadi, jangan pernah bilang overthinking itu kepribadian bawaan ya sebab ada andil kesadaranmu untuk memilihnya. \n\nMenjadi pemikir itu baik, asalkan tidak overthinking. Sesuatu yang berlebihan akan menyakitimu secara keterlaluan, termaksuk isi pikiran. Kalau apa-apa dipikirin, suara sumbang orang lain yang berisik juga didengarin, kita akan capek sendiri. Dirimu itu penting, bukan melulu ekspetasi banyak orang yang harus sibuk dilayani lalu dengan semena-mena menggadaikan kebahagiaanmu. Please jangan jahat, kamu layak mendapati kebahagiaan utuh. \n\nKurang-kurangilah kesibukan memikirkan masa lalu dan masa depan yang belum tentu terjadi secara berlebihan. Ditambah omongan orang lain yang harus ikut dipikirin sampai menganggu hari-harimu. Sudahlah memahami diri sendiri tak pernah mudah, bisa-bisanya merasa jumawa ingin memahami isi kepala orang lain yang heterogen. Mana bisa menyenangkan semua orang, seberapapun kita berusaha mewujudkannya. Nggak akan bisa~\n\nWajar saja buku berjudul Sebuah Seni Untuk Berpikir Bodo Amat karya Mark Manson menjadi best seller The New York Times dan Washington Post, bahkan di Indonesia.  Sebab karya ini bisa jadi obat untuk mewaraskan begitu banyak orang yang akhirnya sadar bahwa menjalani hidup dengan baperan, nggak enakan, insecure-an itu sungguh menyiksa. Sehingga gagasan lebih santuy menyikapi keadaan menjadi menarik untuk dijalani.\n\nLantas apakah penyematan istilah anti overthinking yang menjadi mainstream buat generasi jaman now menandakan kalau kita mulai aware dengan kesehatan mental? Semoga ya! Yasudah daripada sibuk overthinking, bagaimana kalau kita belajar membenahi pikiran menjadi lebih bijak dan sehat? Yuk kita simak satu persatu!\n\n•	Mengurangi Nethink, Siapkan Strategi!\nJangan terlalu banyak memikirkan kemungkinan terburuk yang belum tentu terjadi. Manajemen prioritas dalam rangka menciptakan strategi apa yang mesti dilakukan untuk menghadapi begitu banyak kemungkinan jauh lebih penting dibandingkan memelihara rasa takut. Perasaan negatif yang kita ternak inilah yang sesungguhnya bikin kita mengalami kemunduran dalam melangkah. Ragu-ragu ujung-ujungnya  mengurungi kesempatan. Padahal belum tentu juga datang dua kali. \n\nGini deh, atas segala rasa senang, sedih, marah, kecewa, haru, dan ragam ekspresi lainnya kamu harus belajar menerimanya. Semua perasaanmu itu valid kok. Jangan melakukan denial alias penyangkalan. Ketika kegagalan menghampiri, kamu boleh kok merasa kecewa dan marah. Tapi coba kelola ritme emosimu menjadi lebih terkendali, semisal dengan mengajukan beberapa pertanyaan pada diri setelah kamu puas merasakan marahmu dan menerima semuanya. \n\nPertama, tanyakan tentang “kenapa bisa gagal”. Nggak semua orang mampu memanfaatkan kegagalan untuk cari peluang berhasil di kemudian hari, mestinya setelah kamu tau alasannya kamu bisa set goals baru. Kalau sudah ditarik akar masalahnya, alihkan kembali pikiranmu pada pertanyaan “bagaimana agar aku berhasil saat nanti mencoba lagi?”. Nah sampai di titik kamu bisa mengajukan pertanyaan sekaligus memaparkan jawaban, disitu kamu sudah selangkah lebih maju dari dirimu yang cenderung menyerah dan kalah dengan keadaan. \n\nPercayalah, overthinking itu hanya untuk mereka yang tidak percaya diri. Tidak yakin kalau sebetulnya dirinya mampu menembus batas kesuksesan, bangkit dari keterpurukan, dan melewati kegagalan sebagai bagian dari proses hidup. Sangat jarang, kegagalan dimanfaatkan sebagai timing untuk mengumpulkan energi juang padahal modal itu penting sebagai bahan bakar semangat. Kalau kamu sudah mulai menerima, memaafkan diri, dan berhasil menjawab dua pertanyaan kunci tadi kamu pasti nggak akan betah berlama-lama bersarang pada pikiran berlebihanmu. Jadi, mulailah secara perlahan-lahan ya!\n\n•	Lebih Banyak Dengarin Kata Hati, Omongan Orang Lain Jangan Dibikin Pusing\nKalau dunia semakin berisik, mari tarik nafas dan belajar mendengarkan kata hati. Kamu boleh lihat spion kanan kiri untuk menikmati perjalanan dan mengukur situasi, tapi inget fokus sama tujuan di depan sana. Jangan terlalu sibuk mengalihkan perhatian pada distraksi, nanti lama-lama patokan kamu malah standar sekitar. Semakin jauh, kamu jadi kehilangan identitas karena seringkali pingin hidup kayak orang lain. Padahal dari awal kamu tau tujuanmu dan bahkan punya prinsip-prinsip yang seharusnya nggak bisa diajak kompromi lagi. \n\nTips mendengarkan kata hati cuma satu, kenali diri dan belajar self love. Terdengar klise, tapi nyatanya nggak semua orang sanggup menerjemahi prosesi paling intim antara “me, myself, and I”. Menemukan diri sendiri itu bukan perkara sebentar, ada yang di umur 20 tahun akhirnya baru tau apa kekurangan dan kelebihannya, umur 30 tahun kenal dengan innerchildnya, umur 35 tahun tau kalau ternyata dia punya mental illness. Untuk sampai di tahap sedalam itu, kadang kita nggak hanya butuh kacamata diri sendiri, tapi di beberapa kondisi kita juga butuh professional seperti psikolog dan psikiater. \n\nJangan self diagnose dengan bilang kita punya gangguan mental hanya karena baca referensi di Google. No, nggak sesederhana itu mendiagnosis kesehatan mental. Jadi untuk kenal dengan dirimu, kadang kamu butuh pihak ketiga yang membantumu mencari jalan keluar. Begitu juga kalau kamu merasa overthinking-mu benar-benar menganggu hari-hari. Selain membuatmu takut melangkah, pikiran itu bikin sulit tidur, tidak bersemangat menjalani hari, dan merenggangkan hubunganmu dengan society, segeralah cari tau solusi terbaiknya! \n\nYa, begitu banyak anak muda mampu menciptakan kecerdasan intelektual, sayangnya masih banyak merasa kesulitan mengelola kecerdasan emosional yang kerap melanda jalan pikir. Kalau saja kita mampu melakukan self-control yang baik, belajar mencintai diri secara utuh, barangkali pikiran-pikiran berlebihan yang sering menyerang nan menggerogoti semangat akan terusir jauh-jauh. Ya kalaupun sekarang kamu sedang overthinking gapapa, itu normal kok. Cobalah untuk peluk dirimu sendiri, dan pelan-pelan terapkan dua tips di atas. Semoga membantu meringankan bebanmu yaaa! ',
                  textAlign: TextAlign.justify,
                  style: TextStyle(height: 1.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
