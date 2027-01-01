import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle mystyle(double size, [Color? color, FontWeight? fw]) {
  return GoogleFonts.roboto(
    fontSize: size,
    fontWeight: fw,
    color: color,
  );
}

CollectionReference usercollection =
    FirebaseFirestore.instance.collection('users');
CollectionReference tweetcollection =
    FirebaseFirestore.instance.collection('tweets');
CollectionReference artikelcollection =
    FirebaseFirestore.instance.collection('artikel');

Reference tweetpictures = FirebaseStorage.instance.ref().child('tweetpictures');

const String exampleimage = 'https://cdn.onlinewebfonts.com/svg/img_568656.png';

class DatabaseServices {
  static Future<void> deleteProduct(String id) async {
    await tweetcollection.doc(id).delete();
  }
}
