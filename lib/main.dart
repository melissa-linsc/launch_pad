import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Launch Pad',
      theme: ThemeData(
        textTheme: GoogleFonts.orbitronTextTheme(),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('LaunchPad'),
          centerTitle: false,
          backgroundColor: Colors.black26,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Wrap(
            spacing: 5,
            runSpacing: 5,
            children: List.generate(28, (index) {
              final outlineColors = [
                Color(0xFF067CCB),
                Color(0xFFC40050),
                Color(0xFFA23AB7),
              ];
              int col = index % 4;
              int outlineIdx;
              if (col == 0 || col == 2) {
                outlineIdx = 0;
              } else if (col == 1) {
                outlineIdx = 1;
              } else {
                outlineIdx = 2;
              }
              String ext = ((index + 1) == 20 || (index + 1) >= 22) ? 'wav' : 'mp3';
              String note = '${index + 1}.$ext';
              return Pad(
                Colors.white,
                outlineColors[outlineIdx],
                note,
              );
            }),
          ),
        ),
        backgroundColor: Colors.black26,
      ),
    );
  }
}


class Pad extends StatefulWidget {
  final colorCenter;
  final colorOutline;
  final note;

  Pad(this.colorCenter, this.colorOutline, this.note, {Key? key})
      : super(key: key);

  @override
  _PadState createState() => _PadState();
}

class _PadState extends State<Pad> {
  late Color colorCenter;
  late Color colorOutline;
  final player = AudioPlayer();

  @override
  void initState() {
    colorCenter = widget.colorCenter;
    colorOutline = widget.colorOutline;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          player.play(AssetSource(widget.note));
          colorCenter = Colors.white;
          colorOutline = Colors.white;
        });
        await Future.delayed(const Duration(milliseconds: 500));
        setState(() {
          colorCenter = widget.colorCenter;
          colorOutline = widget.colorOutline;
        });
      },
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(6.0)),
          gradient: RadialGradient(colors: [
            colorCenter,
            colorOutline,
          ], radius: 0.5),
        ),
      ),
    );
  }
}