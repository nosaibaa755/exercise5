import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController _controller1= TextEditingController();
  TextEditingController _controller2= TextEditingController();

  late String controller3;

  void _login(){
    setState(() {
      _controller2.text=_controller1.text;
    }
    );
  }

 /* void _Navgitor(){
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context)=>Printinf(
            name: _controller1.text
        )
        )
    );
  }  */
  @override
  Widget build(BuildContext context) {
    return Column(
        children: [

          SizedBox(height: 20,),

          TextField(
            decoration: InputDecoration(
                labelText: 'Enter the Name',
                hintText:'name' ,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0)
                )
            ),
            controller: _controller1,
          ),

          SizedBox(height: 20,),

          TextField(
            decoration: InputDecoration(
                labelText: ' the Name ',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                )
            ),
            controller: _controller2,
            readOnly: true,
          ),

          SizedBox(height: 20,),

          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[600],
              ),
              onPressed: (){
                _login();
              },
              child: Text('Submit',style: TextStyle(color: Colors.black38),)),

        /*  ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[600],
              ),
              onPressed: (){
                _Navgitor();
              },
              child: Text('Second Page',style: TextStyle(color: Colors.black38),)), */
        ],
      );

  }
}

/*class Printinf extends StatefulWidget {
  final String name;

  Printinf({super.key, required this.name});

  @override
  State<Printinf> createState() => _PrintinfState();
}

class _PrintinfState extends State<Printinf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Print Information'),
        backgroundColor: Colors.teal[600],
      ),

      body:Center(
        child:
        Column(
          children: [
            SizedBox(height: 20,),
            Text(widget.name,style: TextStyle(fontSize: 18),),
            SizedBox(height: 20,),
          ],
        ),
      ),

    );
  }
} */





