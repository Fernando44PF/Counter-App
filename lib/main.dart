import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}




class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
 
 
  int contador = 0;



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
  "$contador",
  style: TextStyle(
    fontSize: 70,
  ),
),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
    backgroundColor: Colors.lightBlue,
  ),
            onPressed: () {
              setState(() {
                contador = contador + 1;
              });
            },
            child: Text("+"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
    backgroundColor: Colors.lightBlue,
  ),
            onPressed: () {
              setState(() {
                contador = contador -1;
                if(contador<0){
                  contador=0;
                }
              });
            }, child: Text("-"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue,
            ),
            onPressed: (){
              setState(() {
                contador=0;
              });
            },child: Text("Iniciar de 0"),
          )
            ],
          ),
        ),
      ),
    );
  }
}