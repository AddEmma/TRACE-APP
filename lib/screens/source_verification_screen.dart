import 'package:flutter/material.dart';

class SourceVerificationScreen extends StatefulWidget {
  const SourceVerificationScreen({super.key});

  @override
  State<SourceVerificationScreen> createState() =>
      _SourceVerificationScreenState();
}

class _SourceVerificationScreenState extends State<SourceVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Source verification',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_outlined)),
        ],
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find Entity',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
            ),
            SizedBox(height: 4),
            Text('Scan QR code or search', style: TextStyle(fontSize: 15)),

            SizedBox(height: 20),

            // SearchAnchor.bar(suggestionsBuilder: (context, controller) => ),
          ],
        ),
      ),
    );
  }
}
