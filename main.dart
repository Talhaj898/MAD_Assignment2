import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Network image
            Image.network(
              'https://picsum.photos/400/200',
              width: 400,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),

            // ElevatedButton
            ElevatedButton(
              onPressed: () => _showSnackBar(context, 'ElevatedButton Pressed!'),
              child: const Text('Show SnackBar'),
            ),

            const SizedBox(height: 10),

            // TextButton
            TextButton(
              onPressed: () {
                print('TextButton Pressed!');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ListScreen()),
                );
              },
              child: const Text('Go to List Screen'),
            ),

            const SizedBox(height: 10),

            // Button to About Screen
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
              child: const Text('Go to About Screen'),
            ),
          ],
        ),
      ),
    );
  }
}

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destinations = [
      {'name': 'Paris', 'desc': 'The City of Light, France'},
      {'name': 'Tokyo', 'desc': 'Capital of Japan, full of culture'},
      {'name': 'New York', 'desc': 'The Big Apple, USA'},
      {'name': 'Sydney', 'desc': 'Famous for its Opera House, Australia'},
      {'name': 'Cairo', 'desc': 'Home of the Pyramids, Egypt'},
      {'name': 'Rome', 'desc': 'The Eternal City, Italy'},
      {'name': 'Dubai', 'desc': 'City of luxury and innovation, UAE'},
      {'name': 'Rio de Janeiro', 'desc': 'Home of Christ the Redeemer, Brazil'},
      {'name': 'Bangkok', 'desc': 'Vibrant capital of Thailand'},
      {'name': 'Cape Town', 'desc': 'Beautiful coastal city in South Africa'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Travel Destinations')),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return ListTile(
            leading: const Icon(Icons.location_on, color: Colors.blue),
            title: Text(destination['name']!),
            subtitle: Text(destination['desc']!),
          );
        },
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attractions = [
      {'image': 'https://picsum.photos/200?1', 'caption': 'Eiffel Tower'},
      {'image': 'https://picsum.photos/200?2', 'caption': 'Great Wall of China'},
      {'image': 'https://picsum.photos/200?3', 'caption': 'Statue of Liberty'},
      {'image': 'https://picsum.photos/200?4', 'caption': 'Colosseum'},
      {'image': 'https://picsum.photos/200?5', 'caption': 'Pyramids of Giza'},
      {'image': 'https://picsum.photos/200?6', 'caption': 'Sydney Opera House'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('About - Tourist Attractions')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Two columns
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: attractions.length,
          itemBuilder: (context, index) {
            final item = attractions[index];
            return Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      item['image']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item['caption']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
