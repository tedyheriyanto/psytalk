import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/login.dart';
import 'package:test/utils/variables.dart';

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final usernamecontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final emailcontroller = TextEditingController();
  final telpcontroller = TextEditingController();
  final _namecontroller = TextEditingController();
  bool _secureText = true;
  bool _isLoading = false;
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    usernamecontroller.dispose();
    passwordcontroller.dispose();
    emailcontroller.dispose();
    telpcontroller.dispose();
    _namecontroller.dispose();
    super.dispose();
  }

  void showHide() {
    setState(() {
      _secureText = !_secureText;
    });
  }

  void submit() {
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      form.save();
      signup();
    }
  }

  Future<void> signup() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final signeduser =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailcontroller.text.trim(),
        password: passwordcontroller.text,
      );

      final user = signeduser.user;
      if (user != null) {
        await usercollection.doc(user.uid).set({
          'nama': _namecontroller.text.trim(),
          'username': usernamecontroller.text.trim(),
          'password': passwordcontroller.text,
          'email': emailcontroller.text.trim(),
          'uid': user.uid,
          'telp': telpcontroller.text.trim(),
          'profilepic': 'https://cdn.onlinewebfonts.com/svg/img_568656.png',
        });
      }

      if (!mounted) return;

      // 1. Tampilkan Pop-Up berhasil di tengah layar
      showDialog(
        context: context,
        barrierDismissible:
            false, // Tidak bisa ditutup manual dengan tap di luar
        builder: (BuildContext dialogContext) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.check_circle,
                    color: Color(0xFF6CB28E),
                    size: 70,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Pendaftaran Berhasil!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Akun Anda telah dibuat.\nMengalihkan ke halaman utama...',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 14,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );

      // 2. Tahan pop-up selama 1,5 detik agar terbaca pengguna
      await Future.delayed(const Duration(milliseconds: 3000));

      if (!mounted) return;

      // 3. Tutup pop-up dialog terlebih dahulu
      Navigator.of(context, rootNavigator: true).pop();

      // 4. Arahkan langsung ke halaman dashboard
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => NavigationPage()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String pesanError = 'Gagal mendaftar: ${e.message}';
      if (e.code == 'email-already-in-use') {
        pesanError = 'Email sudah terdaftar. Silakan gunakan email lain.';
      } else if (e.code == 'weak-password') {
        pesanError = 'Password terlalu lemah.';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(pesanError),
          backgroundColor: Colors.redAccent,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mendaftar: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                    Text(
                      "Buat Akun",
                      style: TextStyle(
                        height: MediaQuery.of(context).size.height * 0.001,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: _namecontroller,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama tidak boleh kosong';
                          }
                          return null;
                        },
                        cursorColor: Colors.black,
                        decoration: const InputDecoration(
                          hintText: "Nama",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: usernamecontroller,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Username tidak boleh kosong';
                          } else if (value.length > 8) {
                            return 'Tidak boleh lebih dari 8 digit ';
                          }
                          return null;
                        },
                        cursorColor: Colors.black,
                        decoration: const InputDecoration(
                          hintText: "Username",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: telpcontroller,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'No Telp tidak boleh kosong';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        cursorColor: Colors.black,
                        decoration: const InputDecoration(
                          hintText: "No Telp",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: emailcontroller,
                        validator: (String? value) =>
                            EmailValidator.validate(value ?? '')
                                ? null
                                : "Masukkan alamat email yang valid",
                        cursorColor: Colors.black,
                        decoration: const InputDecoration(
                          hintText: "Alamat Email",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: passwordcontroller,
                        obscureText: _secureText,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Password tidak boleh kosong';
                          } else if (value.length < 8) {
                            return 'Tidak boleh kurang dari 8 digit ';
                          }
                          return null;
                        },
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          hintText: "Password",
                          suffixIcon: IconButton(
                            color: Colors.black,
                            onPressed: showHide,
                            icon: Icon(
                              _secureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(29),
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 20, horizontal: 40),
                            backgroundColor: Colors.blueGrey,
                          ),
                          onPressed: _isLoading ? null : submit,
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  "MULAI",
                                  style: TextStyle(color: Colors.white),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "SUDAH PUNYA AKUN? ",
                          style:
                              TextStyle(fontSize: 12, color: Colors.blueGrey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return Login();
                                },
                              ),
                            );
                          },
                          child: Text(
                            "MASUK",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.pink[900],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
