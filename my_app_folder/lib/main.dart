import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AppsoluteFirstProject(),
  ));
}

class AppsoluteFirstProject extends StatefulWidget {
  const AppsoluteFirstProject({super.key});

  @override
  State<AppsoluteFirstProject> createState() => _AppsoluteFirstProjectState();
}

class _AppsoluteFirstProjectState extends State<AppsoluteFirstProject> {
  Widget _buildArtItem(String imagePath, String title) {
    return Column(
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Appsolute 미술관',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildArtItem('assets/1.png', '키스'),
                _buildArtItem('assets/2.png', '별이 빛나는 밤'),
                _buildArtItem('assets/3.png', '최후의 만찬'),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildArtItem('assets/4.png', '게르니카'),
                _buildArtItem('assets/5.png', '뭉크의 절규'),
                _buildArtItem('assets/6.png', '모나리자'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}