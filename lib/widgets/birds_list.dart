import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BirdsList extends StatefulWidget {
  const BirdsList({super.key});

  @override
  BirdsListState createState() => BirdsListState();
}

class BirdsListState extends State<BirdsList> {
  List<Map<String, dynamic>> birdsData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getBirdsData();
  }

  Future<void> getBirdsData() async {
    try {
      CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');
      QuerySnapshot querySnapshot = await birdsCollection.get();

      List<Map<String, dynamic>> data = querySnapshot.docs.map((doc) {
        return {
          'name': doc['name'] as String? ?? "Unknown Bird",
          'imagePath': doc['imagePath'] as String? ?? "",
        };
      }).toList();

      setState(() {
        birdsData = data;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching birds data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (birdsData.isEmpty) {
      return const Center(child: Text("No birds found in the database."));
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: birdsData.length,
      itemBuilder: (context, index) {
        final bird = birdsData[index];
        return Card(
          child: Column(
            children: [
              bird['imagePath'].isNotEmpty
                  ? Image.network(
                      bird['imagePath'],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
                    )
                  : const Icon(Icons.image_not_supported, size: 80),
              const SizedBox(height: 10),
              Text(bird['name'], style: const TextStyle(fontSize: 16)),
            ],
          ),
        );
      },
    );
  }
}
