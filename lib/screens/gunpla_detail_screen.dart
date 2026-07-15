import 'package:flutter/material.dart';
import '../models/gunpla.dart';
import 'package:intl/intl.dart';

class GunplaDetailScreen extends StatelessWidget {
  final Gunpla gunpla;

  const GunplaDetailScreen({super.key, required this.gunpla});

  void _showFullImage(BuildContext context, String imagePath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          return Scaffold(
            appBar: AppBar(),
            backgroundColor: Colors.black,
            body: Center(
              child: InteractiveViewer(
                clipBehavior: Clip.none,
                child: Image.network(imagePath), // เปลี่ยนเป็น Image.network
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy-MM-dd');

    return Scaffold(
      appBar: AppBar(title: Text("${gunpla.id}-${gunpla.name}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ID: ${gunpla.id}",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              "Grade: ${gunpla.grade}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Status: ${gunpla.status}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Price: ${gunpla.price} Baht",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Purchase Date: ${dateFormat.format(gunpla.purchaseDate)}",
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              "Assembled Date: ${gunpla.assembledDate != null ? dateFormat.format(gunpla.assembledDate!) : "Not assembled"}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: gunpla.imagePaths.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: GestureDetector(
                      onTap: () => _showFullImage(context, gunpla.imagePaths[index]),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.network( // เปลี่ยนเป็น Image.network
                          gunpla.imagePaths[index],
                          fit: BoxFit.cover,
                          width: 150,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}