import 'package:flutter/material.dart';
import 'ar_view_page.dart';
import 'vr_view_page.dart';

void main() => runApp(const MyApp());

class ModelItem {
  final String id;
  final String title;
  final String description;
  final String modelAsset;
  final String thumbnailAsset;
  const ModelItem({
    required this.id,
    required this.title,
    required this.description,
    required this.modelAsset,
    required this.thumbnailAsset,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AR/VR Viewer',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const RootPage(),
    );
  }
}

class RootPage extends StatefulWidget {
  const RootPage({super.key});
  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _selectedIndex = 1;
  static const List<Widget> _pages = <Widget>[
    InputPage(),
    HomePage(),
    ProfilePage()
  ];
  void _onItemTapped(int i) => setState(() => _selectedIndex = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.input), label: 'Input'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class InputPage extends StatelessWidget {
  const InputPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Input')),
    body: const Center(child: Text('Input placeholder')),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profile')),
    body: const Center(child: Text('Profile placeholder')),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<ModelItem> models = [
    ModelItem(
      id: 'm1',
      title: 'T-Shirt Model',
      description: '3D T-Shirt model in GLTF format',
      modelAsset: 'assets/models/tshirt_model/model.gltf', // point to .gltf
      thumbnailAsset: 'assets/thumbnails/tshirt.png', // add thumbnail image
    ),
    // Add more models here if needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home - Models')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: models.length,
        itemBuilder: (c, i) {
          final m = models[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      m.thumbnailAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(
                        color: Colors.grey[900],
                        child: const Center(
                            child: Icon(Icons.image_not_supported)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(m.description),
                      const SizedBox(height: 10),
                      Row(children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.view_in_ar),
                          label: const Text('AR'),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    ARViewPage(modelPath: m.modelAsset)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.vrpano),
                          label: const Text('VR'),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    VRViewPage(modelPath: m.modelAsset)),
                          ),
                        ),
                      ])
                    ],
                  ),
                )
              ]),
            ),
          );
        },
      ),
    );
  }
}
