import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/utils/variables.dart';

class EditProfilePage extends StatefulWidget {
  final String? username, name, nohp;

  const EditProfilePage({Key? key, this.username, this.name, this.nohp})
    : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  late final TextEditingController usernamecontroller;
  late final TextEditingController namecontroller;
  late final TextEditingController nohpcontroller;

  @override
  void initState() {
    super.initState();
    usernamecontroller = TextEditingController(text: widget.username ?? '');
    namecontroller = TextEditingController(text: widget.name ?? '');
    nohpcontroller = TextEditingController(text: widget.nohp ?? '');
    getcurrentuserinfo();
  }

  @override
  void dispose() {
    usernamecontroller.dispose();
    namecontroller.dispose();
    nohpcontroller.dispose();
    super.dispose();
  }

  Future<void> getcurrentuserinfo() async {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      DocumentSnapshot userdoc = await usercollection
          .doc(firebaseuser.uid)
          .get();
      if (userdoc.exists && userdoc.data() != null && mounted) {
        final data = userdoc.data() as Map<String, dynamic>;
        setState(() {
          if (usernamecontroller.text.isEmpty) {
            usernamecontroller.text = data['username']?.toString() ?? '';
          }
          if (namecontroller.text.isEmpty) {
            namecontroller.text = data['nama']?.toString() ?? '';
          }
          if (nohpcontroller.text.isEmpty) {
            nohpcontroller.text = data['telp']?.toString() ?? '';
          }
        });
      }
    }
  }

  Future<void> _simpanProfil() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await usercollection.doc(user.uid).update({
          'username': usernamecontroller.text.trim(),
          'nama': namecontroller.text.trim(),
          'telp': nohpcontroller.text.trim(),
        });

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Profil berhasil diperbarui'),
            backgroundColor: const Color(0xFF6CB28E),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan perubahan: $e'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.blueGrey[700],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          cursorColor: const Color(0xFF557A8C),
          style: const TextStyle(
            color: Color(0xff455A64),
            fontSize: 15,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Icon(icon, color: const Color(0xFF557A8C), size: 21),
            filled: true,
            fillColor: Colors.grey[50],
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF557A8C),
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Informasi Pribadi",
          style: TextStyle(
            fontSize: 19,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xff557A8C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kartu Form Input
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Detail Akun",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey[800],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Perbarui nama, username, dan nomor telepon Anda.",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blueGrey[400],
                        ),
                      ),
                      const SizedBox(height: 22),
                      _buildTextField(
                        controller: namecontroller,
                        label: "Nama Lengkap",
                        hint: "Masukkan nama lengkap",
                        icon: Icons.person_outline_rounded,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? 'Nama tidak boleh kosong'
                            : null,
                      ),
                      const SizedBox(height: 18),
                      _buildTextField(
                        controller: usernamecontroller,
                        label: "Username",
                        hint: "Masukkan username",
                        icon: Icons.alternate_email_rounded,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? 'Username tidak boleh kosong'
                            : null,
                      ),
                      const SizedBox(height: 18),
                      _buildTextField(
                        controller: nohpcontroller,
                        label: "No. Telepon",
                        hint: "Contoh: 08123456789",
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Tombol Simpan Lebar Penuh
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF557A8C),
                      foregroundColor: Colors.white,
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _isLoading ? null : _simpanProfil,
                    child: _isLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            "Simpan Perubahan",
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
