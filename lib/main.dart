import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  double degre =0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Statefulwidget', textAlign: TextAlign.center),
          backgroundColor: Colors.blueAccent,
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Atelier 4 - statefulwidget",style: TextStyle(fontSize: 36, color: Colors.blueAccent)),
              SizedBox(height: 20),
              Text("la valeur du compteur est : $compteur"),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(onPressed:() {
                  setState(() {
                    compteur ++;
                  }); }  , icon: Icon(Icons.add),),
              IconButton(onPressed:() {
                  setState(() {
                    compteur =0;
                  }); }  , icon: Icon(Icons.refresh),),
              IconButton(onPressed:() {
                  setState(() {
                    compteur --;
                  }); }  , icon: Icon(Icons.remove),),
              

                ],

              ),
              SizedBox(height: 20),
               Text("Merci de choisir le degré de rotation"),
              Slider(value: degre,min: 0,max: 360, onChanged: (value){setState(() {
                degre = value;
              });}),
              Text("Le degré choisi est ${degre.toStringAsFixed(0)}"),
            ],
          ),
        ),
      ),
    );
  }
}
