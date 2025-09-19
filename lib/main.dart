import 'package:flutter/material.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Karen Kaye Torreon Bancale',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ProfilePage(),
    const GalleryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Karen Kaye Torreon Bancale"),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomNavigationBar(
            currentIndex: _currentIndex,
            selectedItemColor: Colors.blue[700],
            onTap: (index) {
              setState(() => _currentIndex = index);
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: "Favorites",
              ),
            ],
          ),
          Container(
            color: Colors.grey[200],
            padding: const EdgeInsets.all(12),
            child: const Center(
              child: Text(
                "@2025 BANCALE_FLUTTER_MIDTERM",
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Profile Info Container
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.account_circle, size: 60, color: Colors.blue),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Karen Kaye",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("IT Student"),
                  ],
                ),
              ),
            ],
          ),
        ),

        buildInfoCard(
          color: Colors.green[100],
          title: "About Me",
          content:
              "I am an IT student from Mater Dei College. "
              "I love sleeping and eating.",
        ),

        buildInfoCard(
          color: Colors.orange[100],
          title: "Education",
          content: "BS Information Technology\nMater Dei College\n2021 - Present\nSenior High School\nSto. Nino Institute\n2019 - 2021\nJunior High School\nSto. Nino Institute\n2015 - 2019\nElementary\nSto. Nino Elemetary School\n2009 - 2015",
        ),

        buildInfoCard(
          color: Colors.red[100],
          title: "Hobbies",
          content: "Adventure\nWatch Documentaries\nPlaying sports",
        ),
      ],
    );
  }

  Widget buildInfoCard({Color? color, required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(content),
        ],
      ),
    );
  }
}

// ---------- PAGE 2 ----------
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 8),
        const Center(
          child: Text(
            "My Gallery",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 8),

        // Grid layout
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              buildGalleryItem("assets/images/0.jpg"),
               //buildGalleryItem("assets/images/1.jpg"),
              // buildGalleryItem("https://media.istockphoto.com/id/614012698/photo/i-am-a-strong-woman.jpg?s=612x612&w=0&k=20&c=NgaKgA0BnOTmFSQbYT5JoayL-OjSLoUKcEQQsxxShX4="),
              // buildGalleryItem("https://picsum.photos/250?image=30"),
            ],
          ),
        ),

        const SizedBox(height: 6),
        Center(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_a_photo),
            label: const Text("Add Photo"),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget buildGalleryItem(String path) {
    return Container(
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[200],
      ),
      clipBehavior: Clip.antiAlias,
      child: path.startsWith("http")
          ? Image.network(path, fit: BoxFit.cover)
          : Image.asset(path, fit: BoxFit.cover),
    );
  }
}
