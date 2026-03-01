import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController scrollController = ScrollController();

  final List<String> _imagePaths = [
    'assets/images/profile1.png',
    'assets/images/profile2.png',
    'assets/images/profile3.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "Social Media",
          style: TextStyle(
          color: Colors.white,

        )
        ),
        backgroundColor: Colors.deepPurple[400],
      ),
      body: ListView(
        controller: scrollController,
        children: [
          GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),

            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              // childAspectRatio: 1,
            ),
            itemCount: 3,
            itemBuilder: (BuildContext context, int index) {
              return Card(

                child: Image.asset(
                  _imagePaths[index],
                  fit: BoxFit.cover,



              ),
              );
            }
            ),
          Container(

            width: 100,
            height: 20,
            color: Colors.deepPurple[100],
          ),

          
          Container(

            padding: EdgeInsets.all(16.0),
            child: Text('Welcome to Social Media App',
            style: TextStyle(color: Colors.white, fontSize: 20),),
          ),
          Container(
            color: Colors.grey,
            height: 200,
            padding: EdgeInsets.all(16.0),
            child: Text(
                'Container 1',
              style: TextStyle(color: Colors.white),
            ),

          ),
          Container(
            color: Colors.green,
            height: 200,
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Container 2',
              style: TextStyle(color: Colors.white),
            ),
          ),
          Container(
            color: Colors.blue,
            height: 200,
            padding: EdgeInsets.all(16.0),
            child: Text(
                'Container 3',
              style: TextStyle(color: Colors.white),
            ),
          ),
          Container(
            color: Colors.grey,
            height: 200,
            padding: EdgeInsets.all(16.0),
            child: Text(
                'Container 4',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

