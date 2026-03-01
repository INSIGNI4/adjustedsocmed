import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'account_selection_screen.dart';

class HomeScreen extends StatefulWidget {

  final String username;

  HomeScreen({required this.username});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<Map<String, dynamic>> friends = [
    {
      "name": "John",
      "image": "assets/images/profile1.png",
    },
    {
      "name": "Anna",
      "image": "assets/images/profile2.png",
    },
    {
      "name": "Mike",
      "image": "assets/images/profile3.png",
    },
    {
      "name": "Dave",
      "image": "assets/images/profile3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                  color: Colors.deepPurple
              ),
              child: Text(
                widget.username,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24
                ),
              ),
            ),

            ListTile(
              title: Text(
                  "My Profile"
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProfileScreen(name: widget.username),
                  ),
                );
              },
            ),

            ListTile(
              title: Text(
                  "Logout"
              ),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AccountSelectionScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: Text(
            "Social Media"
        ),
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: friends.length,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: friends.length,
            itemBuilder: (context, index) {
              var friend = friends[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProfileScreen(name: friend["name"]),
                    ),
                  );
                },
                child: Card(
                  child: Image.asset(
                    friend["image"],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),

          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "News Feed",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          buildPost("Post 1"),
          buildPost("Post 2"),
          buildPost("Post 3"),
        ],
      ),
    );
  }

  Widget buildPost(String title) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(color: Colors.white, fontSize: 18)),
          SizedBox(height: 10),
          Text("Sample post content",
              style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}





















// import 'package:flutter/material.dart';
//
//
// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final ScrollController scrollController = ScrollController();
//
//   final List<String> _imagePaths = [
//     'assets/images/profile1.png',
//     'assets/images/profile2.png',
//     'assets/images/profile3.png',
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: Text(
//           "Social Media",
//           style: TextStyle(
//           color: Colors.white,
//
//         )
//         ),
//         backgroundColor: Colors.deepPurple[400],
//       ),
//       body: ListView(
//         controller: scrollController,
//         children: [
//           GridView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               mainAxisSpacing: 20,
//               crossAxisSpacing: 20,
//               // childAspectRatio: 1,
//             ),
//             itemCount: 3,
//             itemBuilder: (BuildContext context, int index) {
//               return Card(
//
//                 child: Image.asset(
//                   _imagePaths[index],
//                   fit: BoxFit.cover,
//
//
//
//               ),
//               );
//             }
//             ),
//           Container(
//
//             width: 100,
//             height: 20,
//             color: Colors.deepPurple[100],
//           ),
//
//
//           Container(
//
//             padding: EdgeInsets.all(16.0),
//             child: Text('Welcome to Social Media App',
//             style: TextStyle(color: Colors.white, fontSize: 20),),
//           ),
//           Container(
//             color: Colors.grey,
//             height: 200,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//                 'Container 1',
//               style: TextStyle(color: Colors.white),
//             ),
//
//           ),
//           Container(
//             color: Colors.green,
//             height: 200,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//               'Container 2',
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//           Container(
//             color: Colors.blue,
//             height: 200,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//                 'Container 3',
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//           Container(
//             color: Colors.grey,
//             height: 200,
//             padding: EdgeInsets.all(16.0),
//             child: Text(
//                 'Container 4',
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
