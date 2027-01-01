import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class Pertanyaan extends StatelessWidget {
  final String textPertanyaan, textProgress;
  final double textIndicator;

  Pertanyaan(this.textPertanyaan, this.textProgress, this.textIndicator);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(
                left: 5,
                bottom: 15,
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Text(
                  textProgress,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
        LinearPercentIndicator(
          width: MediaQuery.of(context).size.width,
          lineHeight: 8.0,
          percent: textIndicator,
          backgroundColor: Colors.white,
          progressColor: Color(0xFF6CB28E),
          linearStrokeCap: LinearStrokeCap.butt,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
          child: Container(
            height: 140,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Text(
                  textPertanyaan,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    color: Color(0xFF263238),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 7),
      ],
    );
  }
}
