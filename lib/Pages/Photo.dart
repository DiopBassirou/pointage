import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';
// import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class Photo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('PRISE DE PHOTO'),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 92, 169, 222)),
      backgroundColor: Colors.grey[300],
      body: Center(child: EnrollerPhoto()),
    );
  }
}

class EnrollerPhoto extends StatefulWidget {
  EnrollerPhoto({Key? key}) : super(key: key);

  @override
  _EnrollerPhotoState createState() => _EnrollerPhotoState();
}

class _EnrollerPhotoState extends State<EnrollerPhoto> {
  TextEditingController num_etu = new TextEditingController();
  String? id;
  String? data;
  String etu = "avatar.png";
  String? texte;
  String reponse = "";
  String reponses = "";
  String num_etudiant = "";
  bool _visible = true;
  bool visible = false;
  bool visibleP = false;
  bool visibleV = false;
  File? uploadimage;
  File? backup;

  Future<void> chooseImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);
    //set source: ImageSource.camera to get image from camera
    setState(() {
      uploadimage = pickedFile != null ? File(pickedFile.path) : null;
      backup = pickedFile != null ? File(pickedFile.path) : null;
      visible = false;
    });
  }
  Future<void> takePicture() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.camera);
    //set source: ImageSource.camera to get image from camera
    setState(() {
      uploadimage = pickedFile != null ? File(pickedFile.path) : null;
      backup = pickedFile != null ? File(pickedFile.path) : null;
      visible = false;
    });
  }

  void uploadImage() async {
    //show your own loading or progressing code here
    // String uploadurlcoud = "http://mycar.esp.sn/Carte_coud/image_upload.php";
    String uploadurluahb = "https://prison.alwaysdata.net/apiphopphp/image_upload.php";
    // "http://o86fyaqjzb.preview.infomaniak.website/Carte_Uahb/image_upload.php";
    //dont use http://localhost , because emulator don't get that address
    //insted use your local IP address or use live URL
    //hit "ipconfig" in windows or "ip a" in linux to get you local IP
    setState(() {
      backup = null;
      reponses = "En attente de la mise en ligne ...";
    });

    try {
      if (uploadimage == null) {
        setState(() {
          backup = uploadimage;
          reponses = "Aucune image sélectionnée.";
        });
        return;
      }
      List<int> imageBytes = uploadimage!.readAsBytesSync();
      String baseimage = base64Encode(imageBytes);
      print("baseimage: $baseimage");
      //convert file image to Base64 encoding
      var response = await http.post(Uri.parse(uploadurluahb), body: {
        "photo": baseimage,
        "matricule": num_etudiant,
      });
      print(  "Response status: ${response.statusCode}");
      if (response.statusCode == 200) {
        var jsondata = json.decode(response.body);
        //decode json data
        if (jsondata["error"]) {
          //check error sent from server
          print(jsondata["msg"]);

          setState(() {
            reponses = jsondata["msg"];
            backup = uploadimage;
          });

          //if error return from server, show message from server
        } else {
          setState(() {
            uploadimage = null;
            backup = null;
            visibleP = false;
            reponses = "Photo mise en ligne";
          });
        }
      } else {
        print("Error during connection to server");
        //there is error during connecting to server,
        setState(() {
          backup = uploadimage;
          reponses = "Problème de connexion";
        });
        //status code might be 404 = url not found
      }
    } catch (e) {
      print("Error during converting to Base64");
      //there is error during converting file image to base64 encoding.
      setState(() {
        backup = uploadimage;
        reponses = "Probleme de connexion";
      });
    }
  }

  void verifmatricule() async {
    setState(() {
      uploadimage = null;
      visible = false;
      visibleP = false;
      reponses = "";
      num_etudiant = num_etu.text;
    });
    final response = await http.post(
        Uri.parse("https://prison.alwaysdata.net/apiphopphp/verifiMatricule.php"
            // "http://o86fyaqjzb.preview.infomaniak.website/Carte_Uahb/matricule_uahb.php"
            ),
        body: {
          "matricule": num_etu.text,
          "app": "photo"
        });
    print("Response status: ${response.statusCode}");
    print("Response body:${response.body}");
    if (response.statusCode == 200) {
      Map datauser = json.decode(response.body);
      // print("Data User: $datauser");
      // print("NOm: ${datauser['nom']}");
      // print("phto: ${datauser['photo']}");
      setState(() {
        visible = false;
      });
      if (datauser['cas'] == ":1") {
        setState(() {
          reponse = "Ce matricule n'existe pas";
          num_etu.clear();
          _visible = true;
        });
        //_toggle();
      }
      if (datauser['cas'] == ":2") {
        print("datauser: $datauser");
        // if (datauser['inscrit'] == ":1") {
        print("reponse: ${datauser['reponse']}");
        setState(() {
          reponse = datauser['reponse'];
          if(datauser['photo'] != null && datauser['photo'] != ""){
            etu = datauser['photo'];
          } else {
            etu = "https://prison.alwaysdata.net//apiphopphp/photo_comp/avatar.jpg";
          }
          // etu = datauser['photo'];
          visible = true;
          visibleP = true;
        });
        // toggle();
        // }
        // if (datauser['inscrit'] == ":2") {
        //           print("reponse: ${datauser['reponse']}");

        //   setState(() {
        //     reponse = datauser['reponse'];
        //     etu = datauser['photo'];
        //     visible = true;
        //     visibleP = true;
        //   });
        //   // toggle();
        // }
      }
    } else {
      setState(() {
        reponse = "Echec Connexion ";
      });
      throw Exception('Echec Connexion.');
    }
  }

  @override
  initState() {
    super.initState();
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the
    // widget tree.
    super.dispose();
  }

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
        Visibility(
          visible: _visible,
          child: new Container(
            child: new Container(
              padding: EdgeInsets.fromLTRB(15.0, 25.0, 20.0, 15.0),
              child: new Material(
                elevation: 10.0,
                borderRadius: BorderRadius.circular(25.0),
                child: new ListTile(
                  leading: new Icon(Icons.search),
                  title: new TextField(
                    controller: num_etu,
                    decoration: new InputDecoration(
                      hintText: 'Recherche matricule !',
                      border: InputBorder.none,
                    ),
                    //onChanged: onSearchTextChanged,
                  ),
                  trailing: new IconButton(
                    icon: new Icon(Icons.add),
                    onPressed: () {
                      verifmatricule();
                                        },
                  ),
                ),
              ),
            ),
          ),
        ),
        Visibility(
          visible: visible,
          child: SizedBox(
              height: 250, child: Image.network('$etu') //load image from file
              ),
        ),
        Text(
          '$reponse',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18.0),
        ),
        SizedBox(height: 20),
        Text(
          '$reponses',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18.0),
        ),
        Container(
          //show image here after choosing image
          child: uploadimage == null
              ? Container()
              : //if uploadimage is null then show empty container
              Container(
                  //elese show image here
                  child: SizedBox(
                      height: 150,
                      child: Image.file(uploadimage!) //load image from file
                      ),
                ),
        ),
        Container(
          //show upload button after choosing image
          child: backup == null
              ? Container()
              : Container(
                  //elese show uplaod button
                  child: ElevatedButton.icon(
                    onPressed: () {
                      uploadImage();
                      //start uploading image
                    },
                    icon: Icon(Icons.file_upload),
                    label: Text("METTRE EN LIGNE IMAGE"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 92, 169, 222),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
        ),
        Visibility(
          visible: visibleP,
          child: Container(
            child: ElevatedButton.icon(
              onPressed: () {
                chooseImage(); // call choose image function
              },
              icon: Icon(Icons.folder_open,
                  color: const Color.fromARGB(255, 92, 169, 222)),
              label: Text(
                "CHOISIR IMAGE",
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  color: const Color.fromARGB(255, 92, 169, 222),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: const Color.fromARGB(255, 92, 169, 222),
              ),
            ),
          ),
        ),
        Visibility(
          visible: visibleP,
          child: Container(
            child: ElevatedButton.icon(
              onPressed: () {
                takePicture(); // call choose image function
              },
              icon: Icon(Icons.camera_alt,
                  color: const Color.fromARGB(255, 92, 169, 222)),
              label: Text(
                "PRENDRE PHOTO",
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  color: const Color.fromARGB(255, 92, 169, 222),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: const Color.fromARGB(255, 92, 169, 222),
              ),
            ),
          ),
        ),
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
