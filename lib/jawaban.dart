import 'package:flutter/material.dart';

class Jawaban extends StatelessWidget {
  final VoidCallback pilihJawaban;
  final String teksJawab;

  const Jawaban(this.pilihJawaban, this.teksJawab, {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8, left: 10, right: 10),
      child: SizedBox(
        height: 45,
        width: MediaQuery.of(context).size.width,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: pilihJawaban,
          child: Row(
            children: <Widget>[
              const CircleAvatar(
                radius: 10,
                backgroundColor: Color(0xFFDADADA),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 13),
                child: SizedBox(
                  width: 250,
                  child: Text(
                    teksJawab,
                    style: const TextStyle(
                      fontFamily: 'Roboto',
                      color: Color(0xFF737373),
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
