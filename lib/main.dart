import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wireframe App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [HomePage(), DetailPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Detail"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// -------------------- HOME --------------------
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Container(
        decoration: BoxDecoration(
  image: DecorationImage(
    image: AssetImage("assets/"), // foto dari folder assets
    fit: BoxFit.cover,
  ),
),

        child: Column(
          children: [
            Image.network(
              "https://picsum.photos/400/200",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: List.generate(4, (index) {
                  return Card(
                    color: Colors.white.withOpacity(0.8), // biar kelihatan di atas bg
                    child: Center(child: Text("Item ${index + 1}")),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// -------------------- DETAIL --------------------
class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Screen")),
      body: Column(
        children: [
          Image.network("https://picsum.photos/400/200"),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.article),
                  title: Text("Detail item ${index + 1}"),
                  subtitle: Text("Deskripsi singkat untuk item ${index + 2}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------- PROFILE --------------------
class ProfilePage extends StatelessWidget {
  final List<String> namaOrang = [
    "Jokiwi",
    "Prabroro",
    "Wahyu",
    "fufufafa",
    "koe"
  ];

  final List<String> pesanList = [
    "Asu lu!",
    "Lagi dimana?",
    "P",
    "Besok slamet yok",
    "Gass"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Screen")),
      body: Column(
        children: [
          Card(
            margin: EdgeInsets.all(16),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage("assets/zaid.jpg"),
              ),
              title: Text("Wahyu Raditya Ardyanto"),
              subtitle: Text("Hallo"),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Icon(Icons.star, size: 40),
              Icon(Icons.favorite, size: 40),
              Icon(Icons.settings, size: 40),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: namaOrang.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(namaOrang[index][0]), // inisial nama
                    ),
                    title: Text(namaOrang[index]), // ganti dari Pesan ke Nama
                    subtitle: Text(pesanList[index]), // isi pesannya
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}