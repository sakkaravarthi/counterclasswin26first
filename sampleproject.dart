import 'package:flutter/material.dart';
// this import will give me all the functions to un my code on real material

void main() {
  // call a method to run my app which is a class itself
  runApp(MyFirstPage());
}

class MyFirstPage extends StatelessWidget {
  const MyFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('First App'),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Center(
        child: Column( // child represents one widget control
          children: [ // children represents multiple widget control
            // Text('Hi', style: TextStyle(fontSize: 30),),
            // SizedBox(height: 20,),
            // Text('Vanier'),
            SizedBox(height: 20,),
            // design a button that is clickable
            ElevatedButton(
                onPressed: () {
                  // write an anonymous function
                  // now write a logic to pop up a message
                  ScaffoldMessenger.of(context).
                  showSnackBar(SnackBar(content: Text('Login Successful')));
                },
                child: Text('Login')),
            SizedBox(height: 10,),
            // Container(
            //   height: 80,
            //   width: 90,
            //   color: Colors.lightBlueAccent,
            // ),
            SizedBox(height: 10,),
            Image.asset('asset/download.jpg',
            height: 400,
            width: 400,
            fit: BoxFit.cover,),
            SizedBox(height: 10,),
            Row(
              children: [
                Image.asset('asset/download.jpg',
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,),
                Image.asset('asset/download.jpg',
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,),
              ],
            ),
            // code for in-build icon
            Icon(
              Icons.beach_access,
              color: Colors.redAccent,
              size: 40,
            ),
            SizedBox(height: 10,),
            Icon(
              Icons.audiotrack,
              color: Colors.greenAccent,
              size: 40,
            ),

            SizedBox(height: 10,),
            Image.network('https://picsum.photos/536/354',
            height: 100,
            width: 100,),


          ],

        ),
      ),
    );
  }
}
