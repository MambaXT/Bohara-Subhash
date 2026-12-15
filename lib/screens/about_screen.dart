import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Recipe Explorer'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 65,
              backgroundColor: Colors.deepOrange,
              child: Icon(Icons.restaurant_menu, size: 65, color: Colors.white),
            ),

            const SizedBox(height: 20),

            const Text(
              'Recipe Explorer',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              'Discover delicious recipes from around the world!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const ListTile(
              leading: Icon(Icons.restaurant, color: Colors.deepOrange),
              title: Text('Explore Recipes'),
              subtitle: Text('Find recipes from different categories.'),
            ),

            const ListTile(
              leading: Icon(Icons.search, color: Colors.deepOrange),
              title: Text('Search Recipes'),
              subtitle: Text('Search your favorite meals.'),
            ),

            const ListTile(
              leading: Icon(Icons.favorite, color: Colors.red),
              title: Text('Save Favorites'),
              subtitle: Text('Keep your favorite recipes in one place.'),
            ),

            const Divider(),

            const SizedBox(height: 20),

            const Text('Developed by', style: TextStyle(fontSize: 16)),

            const SizedBox(height: 8),

            const Text(
              'Subhash Bohara',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text('Version 1.0.0', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
