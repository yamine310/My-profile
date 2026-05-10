import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile',
            style:TextStyle(
             color:Colors.white,
            ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/yamine.jpg'),
            ),
            SizedBox(height: 16),
            Text(
              'MD YAMEEN HASSAN',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Flutter Beginner & Future App Developer',
              style: TextStyle(fontSize: 18, color: Colors.deepPurple),
            ),
            Text(
              'I love building mobile apps with flutter\nLearning new things every day and \nEnjoying the journey 🚀.' ,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 18),
            InfoCard(

              icon: Icons.location_on,
              title: 'Location',
              detail: 'Dhaka, Bangladesh',
              color: Colors.deepPurple[100]!,
            ),
            InfoCard(

              icon: Icons.school,
              title: 'Education',
              detail: 'BSc in CSE\nSouthest University',

              color: Colors.green[100]!,
            ),
            InfoCard(
              icon: Icons.code,
              title: 'Skills',
              detail: 'Flutter, Dart, Firebase, Git,\nREST API, HTML, CSS',
              color: Colors.blue[100]!,
            ),

            SizedBox(height: 150),
            Text(
              '\nConnect With Me',
              style: TextStyle(fontSize: 18, color: Colors.black),
            ),
            Row(

              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SocialIcon(icon: Icons.facebook, color: Colors.blue, onPressed: () {}),
                SizedBox(width: 16),
                SocialIcon(icon: Icons.code, color: Colors.black, onPressed: () {}),
                SizedBox(width: 16),
                SocialIcon(icon: Icons.email, color: Colors.redAccent, onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final Color color;

  const InfoCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.detail,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      margin: EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(detail),
      ),
    );
  }
}

class SocialIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const SocialIcon({
    Key? key,
    required this.icon,
    required this.color,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      color: color,
      iconSize: 40,
      onPressed: onPressed,
    );
  }
}
