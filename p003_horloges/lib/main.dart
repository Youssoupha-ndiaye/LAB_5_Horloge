import 'dart:async';
// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      /*theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),*/
      debugShowCheckedModeBanner: false,
      home: Horloge(),
    );
  }
}

class Horloge extends StatefulWidget {
  const Horloge({super.key});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  // final String title;

  @override
  State<Horloge> createState() => _HorlogeState();
}

class _HorlogeState extends State<Horloge> {
  String _hCourante = "00";
  String _mCourante = "00";
  String _sCourante = "00";
  late Timer _timerHorloge;
  bool _startHorloge = false;

  void demarrerHorloge(){
  if(_startHorloge == true){
    _timerHorloge = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _hCourante = DateTime.now().hour.toString().padLeft(2, '0');
        _mCourante = DateTime.now().minute.toString().padLeft(2, '0');        
        _sCourante = DateTime.now().second.toString().padLeft(2, '0');    
      });
    });
  }
}

void arreterHorloge(){
  if(_startHorloge == false){
    _timerHorloge.cancel();
  }
}

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      body : Center(
        child : Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFe66465),
                Color(0XFF9198e5),
              ]
            ),
          ),
          child: bulidColonneCentral(),
        ),
      ),
    );
}

ElevatedButton buildStartButton() {
  return ElevatedButton(
    onPressed: () {
      if(_startHorloge == false){
        _startHorloge = !_startHorloge;
        demarrerHorloge();
      }
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      // shape: const CircleBorder(),
      // padding: const EdgeInsets.all(24),
      minimumSize: Size(100, 50),
    ),
    child: const Icon(
      Icons.play_arrow,
      color: Colors.white,
      size: 25,
    ),
  );
}

ElevatedButton buildPauseButton() {
  return ElevatedButton(
    onPressed: () {
      if (_startHorloge == true) {
          _startHorloge = !_startHorloge;
          arreterHorloge();
        }
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      // shape: const CircleBorder(),
      // padding: const EdgeInsets.all(24),
      minimumSize: Size(100, 50),
    ),
    child: Icon(
      Icons.pause,
      color: Colors.white,
      size: 25,
    ),
  );
}

Row buildLigneControle() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      buildStartButton(),
      buildPauseButton(),
    ],
  );
}

Widget buildaffichageHoraire(value , texte){
  return Container(
    height:150 , width : 100,
    margin: EdgeInsets.only(right : 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child : Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("$value", 
        style: TextStyle(fontSize: 80, fontWeight: FontWeight.w500 , color: Colors.blueGrey),
        ),
        Text("$texte", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300 , color: Colors.blueGrey),
        ),
      ],
    ),
  );
}

Row buildHeureCourant(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
        buildaffichageHoraire(_hCourante, "heures"),
        buildaffichageHoraire(_mCourante, "minutes"),
        buildaffichageHoraire(_sCourante, "secondes"),
    ],
  );
}

Column bulidColonneCentral(){
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      buildHeureCourant(),
      buildLigneControle(),
    ],
  );
  }
}