import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/art.dart';
import 'package:test/pages/artikel.dart';
import 'package:test/utils/variables.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? name;
  String? uid;

  @override
  void initState() {
    super.initState();
    getcurrentuserinfo();
    getcurrentuseruid();
  }

  Future<void> getcurrentuserinfo() async {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      DocumentSnapshot userdoc =
          await usercollection.doc(firebaseuser.uid).get();
      if (userdoc.exists && userdoc.data() != null) {
        final data = userdoc.data() as Map<String, dynamic>;
        setState(() {
          name = data['nama']?.toString();
        });
      }
    }
  }

  void getcurrentuseruid() {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      setState(() {
        uid = firebaseuser.uid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: ListView(
        children: <Widget>[
          Column(
            children: <Widget>[
              SizedBox(
                height: size.height * 0.5,
                child: Stack(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.only(bottom: 40),
                      height: size.height * 0.5 - 65,
                      decoration: const BoxDecoration(
                        color: Colors.blueGrey,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(0),
                          bottomRight: Radius.circular(0),
                        ),
                      ),
                      child: Row(
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(top: 65, left: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Halo,',
                                  style: TextStyle(
                                    fontFamily: "Roboto",
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                Text(
                                  name ?? '',
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    fontFamily: "Roboto",
                                    fontSize: 30,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                const Text(
                                  'Semoga Harimu Menyenangkan',
                                  style: TextStyle(
                                    fontFamily: "Roboto",
                                    fontSize: 18,
                                    color: Color(0xFFB9D0DB),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 3.0,
                      left: 10.0,
                      right: 10.0,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15.0),
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 20),
                              blurRadius: 90,
                              color:
                                  Colors.blueGrey[100]!.withValues(alpha: 0.65),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 20, bottom: 20),
                              child: Image.asset(
                                "assets/images/home.png",
                                alignment: Alignment.centerLeft,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(top: 35.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Relax",
                                    style: TextStyle(
                                      color: Color(0xFF5B7684),
                                      fontFamily: "Roboto",
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "Tarik napas dalam,\nbaca beberapa artikel\ndi bawah ini untuk\nmengisi pikiran Anda",
                                    style: TextStyle(
                                      color: Color(0xFF658290),
                                      fontFamily: "Roboto",
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {},
            child: Column(
              children: <Widget>[
                ListTile(
                  title: const Text(
                    'Relaxing Story',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22.0,
                    ),
                  ),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Artikel()),
                      );
                    },
                    child: const Text('lihat semua'),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 145,
                  margin: const EdgeInsets.only(top: 15),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: <Widget>[
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Show()),
                          );
                        },
                        child: Container(
                          width: 220,
                          height: MediaQuery.of(context).size.height,
                          margin: const EdgeInsets.only(left: 12, right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              fit: BoxFit.fitHeight,
                              image: AssetImage('assets/images/art1.png'),
                              alignment: Alignment.bottomCenter,
                            ),
                            color: const Color(0XFF304B5B),
                          ),
                          child: const ListTile(
                            subtitle: Padding(
                              padding: EdgeInsets.only(top: 100),
                              child: Text(
                                'Kurangi Stress, dengan Manajemen Handphone',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Show2()),
                          );
                        },
                        child: Container(
                          width: 220,
                          height: MediaQuery.of(context).size.height,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/images/art2.png'),
                              alignment: Alignment.bottomCenter,
                            ),
                            color: Colors.white,
                          ),
                          child: const ListTile(
                            subtitle: Padding(
                              padding: EdgeInsets.only(top: 100),
                              child: Text(
                                'Mengatasi Stress dengan Mindfulness',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Show3()),
                          );
                        },
                        child: Container(
                          width: 220,
                          height: 180,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/images/art3.png'),
                              alignment: Alignment.bottomCenter,
                            ),
                            color: Colors.white,
                          ),
                          child: const ListTile(
                            subtitle: Padding(
                              padding: EdgeInsets.only(top: 100),
                              child: Text(
                                'Merawat Kesehatan Mental lewat Journaling',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Show4()),
                          );
                        },
                        child: Container(
                          width: 220,
                          height: 180,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/images/art4.png'),
                              alignment: Alignment.bottomCenter,
                            ),
                            color: Colors.white,
                          ),
                          child: const ListTile(
                            subtitle: Padding(
                              padding: EdgeInsets.only(top: 100),
                              child: Text(
                                'Seni Berpikir Anti Overthinking Di Era Digital',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
