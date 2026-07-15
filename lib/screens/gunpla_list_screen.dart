import 'package:flutter/material.dart';
import '../data/gunpla_data.dart';
import 'gunpla_detail_screen.dart';

class GunplaListScreen extends StatelessWidget {
  const GunplaListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Gunpla Collection'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: dummyGunplaList.length,
        itemBuilder: (context, index) {
          final gunpla = dummyGunplaList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  gunpla.imagePaths[0],
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                ),
              ),
              title: Text(gunpla.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${gunpla.grade} • ${gunpla.status}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GunplaDetailScreen(gunpla: gunpla),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}