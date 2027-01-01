import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome5_icons.dart';

class EditPost extends StatefulWidget {
  final DocumentReference index;
  final String tweet, title;

  const EditPost({
    Key? key,
    required this.index,
    required this.tweet,
    required this.title,
  }) : super(key: key);

  @override
  _EditPostState createState() => _EditPostState();
}

class _EditPostState extends State<EditPost> {
  final _tweetcontroller = TextEditingController();
  final _titlecontroller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool uploading = false;

  void setValueForm() {
    _tweetcontroller.text = widget.tweet;
    _titlecontroller.text = widget.title;
  }

  Future<void> prosesEdit() async {
    setState(() {
      uploading = true;
    });

    try {
      await FirebaseFirestore.instance.runTransaction((Transaction tr) async {
        DocumentSnapshot snapshot = await tr.get(widget.index);
        tr.update(snapshot.reference, {
          "tweet": _tweetcontroller.text.trim(),
          "title": _titlecontroller.text.trim(),
        });
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Cerita berhasil diperbarui"),
          backgroundColor: const Color(0xFF6CB28E),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      debugPrint("ERROR EDIT POST: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal memperbarui cerita: $e"),
            backgroundColor: Colors.red[400],
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          uploading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    setValueForm();
  }

  @override
  void dispose() {
    _tweetcontroller.dispose();
    _titlecontroller.dispose();
    super.dispose();
  }

  void submit() {
    FocusScope.of(context).unfocus();
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      prosesEdit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF557A8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Edit Cerita",
          style: TextStyle(
            fontFamily: 'Roboto',
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kartu Form Edit Cerita
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF557A8C).withOpacity(0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Kecil di dalam Kartu
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6CB28E).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              FontAwesome5.edit,
                              color: Color(0xFF6CB28E),
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Perbarui Ceritamu",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF263238),
                                  ),
                                ),
                                Text(
                                  "Ubah judul atau isi cerita yang ingin dibagikan",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.blueGrey[400],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),

                      // Label Judul
                      Text(
                        'Judul Cerita',
                        style: TextStyle(
                          color: Colors.blueGrey[700],
                          fontFamily: 'Roboto',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Input Judul
                      TextFormField(
                        cursorColor: const Color(0xFF557A8C),
                        controller: _titlecontroller,
                        maxLines: 1,
                        textInputAction: TextInputAction.next,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Judul tidak boleh kosong';
                          }
                          return null;
                        },
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF263238),
                        ),
                        decoration: InputDecoration(
                          hintText: "Apa masalah yang kamu alami?",
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                            fontFamily: 'Roboto',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          prefixIcon: const Icon(
                            Icons.title_rounded,
                            color: Color(0xFF557A8C),
                            size: 20,
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF6F9FB),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xFF557A8C),
                              width: 1.5,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.red.shade300),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: Colors.red.shade400,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Label Deskripsi
                      Text(
                        'Deskripsi Cerita',
                        style: TextStyle(
                          color: Colors.blueGrey[700],
                          fontFamily: 'Roboto',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Input Deskripsi
                      TextFormField(
                        controller: _tweetcontroller,
                        cursorColor: const Color(0xFF557A8C),
                        minLines: 7,
                        maxLines: 12,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Deskripsi tidak boleh kosong';
                          }
                          return null;
                        },
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF37474F),
                          height: 1.45,
                        ),
                        decoration: InputDecoration(
                          hintText: "Jelaskan masalahmu di sini...",
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                            fontFamily: 'Roboto',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF6F9FB),
                          contentPadding: const EdgeInsets.all(16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.grey.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xFF557A8C),
                              width: 1.5,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.red.shade300),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: Colors.red.shade400,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
// Tombol Simpan Modern
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: uploading ? null : submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6CB28E),
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shadowColor: const Color(0xFF6CB28E).withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: uploading
                        ? const SizedBox.shrink()
                        : const Icon(Icons.check_circle_outline_rounded,
                            size: 20),
                    label: uploading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            'Simpan Perubahan',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
