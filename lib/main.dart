import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyInstagramApp());
}

class MyInstagramApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InstagramHomePage(),
    );
  }
}

class InstagramHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          "Instagram",
          style: TextStyle(
            color: Colors.black,
            fontFamily: "Billabong", // شكل شبيه بإنستجرام
            fontSize: 32,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: FaIcon(FontAwesomeIcons.facebookMessenger,
                color: Colors.black, size: 22),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- Stories ----------------
            Container(
              height: 100,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  storyCard("https://picsum.photos/200?random=1", "أنت"),
                  storyCard("https://picsum.photos/200?random=2", "Ali"),
                  storyCard("https://picsum.photos/200?random=3", "Sara"),
                  storyCard("https://picsum.photos/200?random=4", "Khaled"),
                  storyCard("https://picsum.photos/200?random=5", "Omar"),
                ],
              ),
            ),

            // ---------------- Post ----------------
            postCard(
              profilePic: "https://picsum.photos/50/50?random=6",
              name: "unknown_user",
              postImage: "https://picsum.photos/500/400?random=10",
              likes: "1,245",
              caption: "صورة جميلة من الرحلة 🌸",
              time: "منذ ساعتين",
            ),

            Divider(),

            postCard(
              profilePic: "https://picsum.photos/50/50?random=12",
              name: "guest_account",
              postImage: "https://picsum.photos/500/400?random=15",
              likes: "980",
              caption: "Just chilling 😎",
              time: "قبل 5 ساعات",
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 28), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.search, size: 28), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined, size: 28), label: "Add"),
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.heart, size: 24), label: "Likes"),
          BottomNavigationBarItem(
              icon: CircleAvatar(
                radius: 12,
                backgroundImage: NetworkImage("https://picsum.photos/50/50"),
              ),
              label: "Profile"),
        ],
      ),
    );
  }
// ---------------- Story Card ----------------
  Widget storyCard(String imgUrl, String name) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5),
      width: 70,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.pink,
            child: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(imgUrl),
            ),
          ),
          SizedBox(height: 5),
          Text(name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: Colors.black)),
        ],
      ),
    );
  }

  // ---------------- Post Card ----------------
  Widget postCard({
    required String profilePic,
    required String name,
    required String postImage,
    required String likes,
    required String caption,
    required String time,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(profilePic),
          ),
          title: Text(name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          trailing: Icon(Icons.more_vert),
        ),

        // Image
        Image.network(postImage),

        // Actions
        Row(
          children: [
            IconButton(
              icon: FaIcon(FontAwesomeIcons.heart),
              onPressed: () {},
            ),
            IconButton(
              icon: FaIcon(FontAwesomeIcons.comment),
              onPressed: () {},
            ),
            IconButton(
              icon: FaIcon(FontAwesomeIcons.paperPlane),
              onPressed: () {},
            ),
            Spacer(),
            IconButton(
              icon: FaIcon(FontAwesomeIcons.bookmark),
              onPressed: () {},
            ),
          ],
        ),

        // Likes
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text("$likes إعجاب",
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),

        // Caption
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                    text: "$name ",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black)),
                TextSpan(
                    text: caption, style: TextStyle(color: Colors.black)),
              ],
            ),
          ),
        ),

        // Time
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(time,
              style: TextStyle(color: Colors.grey, fontSize: 12)),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}