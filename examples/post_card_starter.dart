import 'package:flutter/material.dart';

void main() => runApp(const WorkshopApp());

class WorkshopApp extends StatelessWidget {
  const WorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Food Journal')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            PostCard(initials: 'AM', comment: 'Made lunch today', time: '5 min ago'),
            PostCard(initials: 'SK', comment: 'Tried a new recipe', time: '12 min ago'),
            // TODO 1: Add a third PostCard with a long comment.
          ],
        ),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final String initials;
  final String comment;
  final String time;

  const PostCard({super.key, required this.initials,
    required this.comment, required this.time});

  @override
  Widget build(BuildContext context) {
    // TODO 3: Make the card respond to a tap.
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(child: Text(initials)),
            const SizedBox(width: 12),
            // TODO 2: Repair overflow in this text area.
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(comment, style: Theme.of(context).textTheme.titleMedium),
                Text(time, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
