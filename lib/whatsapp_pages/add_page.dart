import 'package:flutter/material.dart';

class AddPage extends StatelessWidget {
  const AddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Updates,',
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        backgroundColor: Colors.lightBlue,
        actions: [Icon(Icons.qr_code_scanner),
        Icon(Icons.search),
        Icon(Icons.more_vert)],
      ),
      body: Column(
        children: [
          CircleAvatar(radius: 100,
          child: Column(
            children: [
              Image.network('https://thumbs.dreamstime.com/b/puzzle-blue-background-white-letters-say-any-questions-jigsaw-placed-middle-381778542.jpg'),
            Spacer(),
            Row(
              children: [
                Text('hello'),
              ],
            )
            ],
          )
          ),


        ],
      ),
    );
  }
}
