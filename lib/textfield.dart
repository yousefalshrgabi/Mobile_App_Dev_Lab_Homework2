import 'package:flutter/material.dart';
import 'package:yousef_alshrgabi_hw2/page2.dart';

class MyTextfield extends StatefulWidget {
  const MyTextfield({super.key});

  @override
  State<MyTextfield> createState() => _MyTextfieldState();
}

class _MyTextfieldState extends State<MyTextfield> {
  TextEditingController _c1 = TextEditingController();
  TextEditingController _c2 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Home Work2 Textfield",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blueGrey,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _c1,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter any thing',
                ),
              ),
              SizedBox(height: 16.0),
              TextField(
                controller: _c2,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _c2 = _c1;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white),
                    child: Text("Press for paste"),
                  ),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Page2(appbar: _c1.text)));
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey,
                          foregroundColor: Colors.white),
                      child: Text("Next Page"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
