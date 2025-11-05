import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Clothing size store"),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Please,Choose size!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                        hintText: "Search clothing, sizes...",
                        border: InputBorder.none,
                        icon: Icon(Icons.search)),
                  ),
                ),

                const SizedBox(height: 20),

                // Sample Banner
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    "https://static.vecteezy.com/system/resources/thumbnails/007/632/257/small/clothing-size-labels-line-icon-tag-from-xs-to-4xl-vector.jpg",
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Select Clothing Size",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                // Row with clothing image + sizes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Image.network(
                          "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab",
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 8),
                        const Text("T-Shirt",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Row(
                          children: const [
                            SizeBox("S"),
                            SizeBox("M"),
                            SizeBox("L"),
                          ],
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/5258/5258257.png",
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 8),
                        const Text("Jeans",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Row(
                          children: const [
                            SizeBox("28"),
                            SizeBox("30"),
                            SizeBox("32"),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/82/82119.png",
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 8),
                        const Text("Dress",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Row(
                          children: const [
                            SizeBox("S"),
                            SizeBox("M"),
                            SizeBox("L"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Small Size Box Widget (Reusable)
class SizeBox extends StatelessWidget {
  final String size;
  const SizeBox(this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(size),
    );
  }
}
