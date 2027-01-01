import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test/utils/variables.dart';

class EditPicture extends StatefulWidget {
  final String? profilepic;

  const EditPicture({Key? key, this.profilepic}) : super(key: key);

  @override
  _EditPictureState createState() => _EditPictureState();
}

class _EditPictureState extends State<EditPicture> {
  String? profilepic;
  TextEditingController profilepiccontroller = TextEditingController();
  Uint8List? _imageBytes;
  String? uid;
  bool _isUploading = false;

  Future<void> pickImage(ImageSource imgsource) async {
    final XFile? image = await ImagePicker().pickImage(source: imgsource);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    profilepic = widget.profilepic;
    getcurrentuseruid();
    getcurrentuserinfo();
    setValueForm();
  }

  void setValueForm() {
    profilepiccontroller.text = widget.profilepic ?? '';
  }

  Future<void> getcurrentuserinfo() async {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      DocumentSnapshot userdoc =
          await usercollection.doc(firebaseuser.uid).get();
      if (userdoc.exists && userdoc.data() != null) {
        final data = userdoc.data() as Map<String, dynamic>;
        setState(() {
          profilepic = data['profilepic']?.toString();
        });
      }
    }
  }

  Future<void> optionsdialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          children: [
            SimpleDialogOption(
              onPressed: () => pickImage(ImageSource.gallery),
              child: Text(
                "Gambar dari galeri",
                style: mystyle(
                  15,
                  const Color(0xFF557A8C),
                  FontWeight.w400,
                ),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => pickImage(ImageSource.camera),
              child: Text(
                "Ambil gambar",
                style: mystyle(
                  15,
                  const Color(0xFF557A8C),
                  FontWeight.w400,
                ),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Batalkan",
                style: mystyle(
                  15,
                  const Color(0xFF557A8C),
                  FontWeight.w400,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<String> uploadimage(String id) async {
    UploadTask storageUploadTask = tweetpictures.child(id).putData(
          _imageBytes!,
          SettableMetadata(contentType: 'image/jpeg'),
        );
    TaskSnapshot storageTaskSnapshot = await storageUploadTask;
    String downloadurl = await storageTaskSnapshot.ref.getDownloadURL();
    return downloadurl;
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
    ImageProvider? avatarImage;
    if (_imageBytes != null) {
      avatarImage = MemoryImage(_imageBytes!);
    } else if (profilepic != null && profilepic!.isNotEmpty) {
      avatarImage = NetworkImage(profilepic!);
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Foto Profil",
          style: TextStyle(
            fontSize: 20,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: const Color(0xff557A8C),
        elevation: 1,
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 16, top: 50, right: 16),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: ListView(
            children: [
              InkWell(
                onTap: () => optionsdialog(),
                child: Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 4,
                            color: Theme.of(context).scaffoldBackgroundColor,
                          ),
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: 2,
                              blurRadius: 10,
                              color: Colors.black.withValues(alpha: 0.1),
                              offset: const Offset(0, 10),
                            )
                          ],
                          shape: BoxShape.circle,
                          image: avatarImage != null
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: avatarImage,
                                )
                              : null,
                        ),
                        child: avatarImage == null
                            ? const Icon(Icons.person, size: 60)
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 4,
                              color: Theme.of(context).scaffoldBackgroundColor,
                            ),
                            color: Colors.green,
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF738C98),
                      padding: const EdgeInsets.symmetric(horizontal: 65),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed:
                        (_imageBytes == null || _isUploading || uid == null)
                            ? null
                            : () async {
                                setState(() {
                                  _isUploading = true;
                                });
                                String imageurl = await uploadimage(uid!);
                                await usercollection
                                    .doc(FirebaseAuth.instance.currentUser!.uid)
                                    .update({
                                  'profilepic': imageurl,
                                });
                                if (!mounted) return;
                                setState(() {
                                  profilepic = imageurl;
                                  _isUploading = false;
                                });
                                Navigator.pop(context);
                              },
                    child: Text(
                      _isUploading ? "Menyimpan..." : "Simpan",
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
