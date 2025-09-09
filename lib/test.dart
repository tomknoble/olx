import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Homepage(),));
}

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String name="tom";
  Color boxcolor= Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        print(name);

        if(name=="tom"){
          name="Muhsin";
          boxcolor=Colors.yellow;
        }else{
          name="tom";
          boxcolor=Colors.red;
        }
        print(name);
        setState(() {});
      }),
      body:Center(child: Container(
        color: boxcolor,
        height: 100,
        width: 100,
        child: Center(child: Text(name,style: TextStyle(color: Colors.white,fontSize: 20,fontWeight:FontWeight.bold),)),

      ),)
    );
  }
}
