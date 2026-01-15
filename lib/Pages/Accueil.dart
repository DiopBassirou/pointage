import 'package:carte_coud/Pages/Photo.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_session/flutter_session.dart';

class Welcome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Accueil MyPhoto'),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 74, 157, 195)),
      backgroundColor: Colors.grey[300],
      body: Center(child: PageAccueil()),
    );
  }
}

class PageAccueil extends StatefulWidget {
  // NfcScan({Key key}) : super(key: key);

  @override
  _PageAccueilState createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  bool visible = false;
  String log = "";
  String message = "Powered by CRENT, Copyright © ESP";

  get key => null;

  get title => null;
  @override
  initState() {
    super.initState();
    visible = false;
    // writerController.text = 'Flutter NFC Scan';
  }

  final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.white,
    backgroundColor: const Color.fromARGB(255, 94, 169, 222),
    minimumSize: Size(100, 50),
    padding: EdgeInsets.symmetric(horizontal: 26),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: false,
      padding: EdgeInsets.all(15.0),
      children: <Widget>[
        CircleAvatar(
          radius: 80, // correspond à la moitié de la taille que tu veux
          backgroundImage: AssetImage("assets/images/logo.png"),
          backgroundColor: Colors.transparent, // fond transparent
        ),
        SizedBox(height: 30),
        Visibility(
          visible: true,
          child: ElevatedButton(
            style: raisedButtonStyle,
            child: Text(
              'METTRE EN LIGNE PHOTO',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
                color: Colors.white,
              ),
            ),
            onPressed: () {
              //if(log.length==0)
              //Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(key: key, title: title)));
              //else
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Photo()),
              );
            },
          ),
        ),
        SizedBox(height: 30),
        SizedBox(height: 220),
        Column(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
          Text(
            'Powered by RdiNOV, Copyright © RdiNOV',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10.0),
          ),
        ]),
      ],
    );
  }
}
