import 'package:flutter/material.dart';
void main()
{
  runApp(MyCounterDemo());
}

class MyCounterDemo extends StatelessWidget {
  const MyCounterDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyCountpage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
// i will create a stateful layer because
// there is a change in data when clicked

class MyCountpage extends StatefulWidget {
  const MyCountpage({super.key});

  @override
  State<MyCountpage> createState() => _MyCountpageState();
  // this state class captures the present state of the app
}

class _MyCountpageState extends State<MyCountpage> {
  // create a variable
  int counter = 0;
  // write functions to increment and decrement the counter

  void add() {
    setState(() {
      counter++;
    });

  }

  void minus() {
    setState(() {
      counter--;
    });
  }

  @override
  // this class is used to redraw/rerun the engine to design the new state
  // the actions are captured in the setState method

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Demo'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton
              (onPressed: add,
                child: Text('+')),
            SizedBox(height: 10,),
            Text('${counter}'),
            SizedBox(height: 10,),
            ElevatedButton
              (onPressed: minus,
                child: Text('-')),
          ],
        ),
      ),
    );
  }
}
