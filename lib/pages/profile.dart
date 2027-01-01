import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test/editpicture.dart';
import 'package:test/editprofile.dart';
import 'package:test/login.dart';
import 'package:test/utils/variables.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({Key? key}) : super(key: key);

  @override
  _ProfilPageState createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  String? uid;
  String? username;
  String? name;
  String? nohp;
  String? email;
  String? profilepic;

  @override
  void initState() {
    super.initState();
    getcurrentuseruid();
    getcurrentuserinfo();
  }

  Future<void> getcurrentuserinfo() async {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      DocumentSnapshot userdoc =
          await usercollection.doc(firebaseuser.uid).get();
      if (userdoc.exists && userdoc.data() != null) {
        final data = userdoc.data() as Map<String, dynamic>;
        if (!mounted) return;
        setState(() {
          username = data['username']?.toString();
          name = data['nama']?.toString();
          email = data['email']?.toString();
          nohp = data['telp']?.toString();
          profilepic = data['profilepic']?.toString();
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

  Future<void> warning() {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Image.asset(
                  "assets/images/logout.png",
                  height: 60,
                  width: 60,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Anda yakin mau keluar dari aplikasi?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black87,
                    fontFamily: 'Roboto',
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF5A93AD),
                          side: const BorderSide(color: Color(0xFF5A93AD)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Batal'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5A93AD),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: _logout,
                        child: const Text('Keluar'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => NavigationPage()),
      (route) => false,
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF557A8C).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF557A8C), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey[400],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value.isNotEmpty ? value : '-',
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 16,
                    color: Color(0xff455A64),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            // Gambar header latar belakang
            SizedBox(
              width: double.infinity,
              height: 210,
              child: Image.asset(
                "assets/images/tema.png",
                fit: BoxFit.cover,
              ),
            ),

            // Latar putih melengkung + seluruh konten profil
            Column(
              children: [
                const SizedBox(height: 150),
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    // Kontainer putih utama
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 48),
                      padding: const EdgeInsets.fromLTRB(20, 62, 20, 30),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(28.0),
                          topRight: Radius.circular(28.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          // Nama Lengkap
                          Text(
                            name ?? 'Memuat...',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueGrey[800],
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Username
                          Text(
                            (username != null && username!.isNotEmpty)
                                ? '@$username'
                                : '',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.blueGrey[400],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Tombol Edit Profil
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF6CB28E),
                              side: const BorderSide(
                                color: Color(0xFF6CB28E),
                                width: 1.5,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 10,
                              ),
                              shape: const StadiumBorder(),
                            ),
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: const Text(
                              "Edit Profil",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditProfilePage(
                                    username: username ?? '',
                                    name: name ?? '',
                                    nohp: nohp ?? '',
                                  ),
                                ),
                              ).then((_) => getcurrentuserinfo());
                            },
                          ),
                          const SizedBox(height: 28),
// Kartu Informasi Akun
                          _buildInfoCard(
                            icon: Icons.email_outlined,
                            label: "Email",
                            value: email ?? '',
                          ),
                          _buildInfoCard(
                            icon: Icons.phone_outlined,
                            label: "No. Telepon",
                            value: nohp ?? '',
                          ),
                          const SizedBox(height: 20),
// Tombol Keluar
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.red[400],
                                side: BorderSide(color: Colors.red.shade300),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(Icons.logout_rounded, size: 20),
                              label: const Text(
                                "Keluar",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              onPressed: warning,
                            ),
                          ),
                        ],
                      ),
                    ),
// Foto Profil mengambang di batas atas kontainer putih
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditPicture(
                              profilepic: profilepic ?? '',
                            ),
                          ),
                        ).then((_) => getcurrentuserinfo());
                      },
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.12),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 46,
                              backgroundColor: Colors.blueGrey[100],
                              backgroundImage:
                                  (profilepic != null && profilepic!.isNotEmpty)
                                      ? NetworkImage(profilepic!)
                                      : null,
                              child: (profilepic == null || profilepic!.isEmpty)
                                  ? Icon(
                                      Icons.person,
                                      size: 46,
                                      color: Colors.blueGrey[600],
                                    )
                                  : null,
                            ),
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Color(0xFF557A8C),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
