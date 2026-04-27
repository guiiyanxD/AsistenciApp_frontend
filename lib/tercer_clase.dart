import 'package:flutter/material.dart';

class TercerClase extends StatelessWidget{
  TercerClase();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clase de contenedores',
      home: Scaffold(
        backgroundColor: Color(0xFFFF0000),
        appBar: AppBar(
          title: Text("Clase de contenedores"),
          leading: Icon(Icons.supervisor_account_rounded),
        ),
        body: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(5),
              child: Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Center(
                  child: Image(image: AssetImage("images/splash.png")),
                )
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5),
              child: Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: const Center(
                  child: Image(image: AssetImage("images/test.png")),
                ),
              ),
            )
          ],
        )
      ),
    );
  }
}