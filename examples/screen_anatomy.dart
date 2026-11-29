import 'package:flutter/material.dart';

void main() => runApp(const JournalApp());

class JournalApp extends StatelessWidget {
  const JournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const JournalScreen(),
    );
  }
}

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: const Text('Food Journal'),
        actions: [
          IconButton(icon: const Icon(Icons.search),
              onPressed: () => debugPrint('Search tapped')),
          IconButton(icon: const Icon(Icons.settings_outlined),
              onPressed: () => debugPrint('Settings tapped')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PostCard(initials: 'AM', comment: 'Made lunch today', time: '5 min ago'),
          PostCard(initials: 'SK', comment: 'Tried a new recipe', time: '12 min ago'),
        ],
      ),
      bottomNavigationBar: const NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Journal'),
          NavigationDestination(icon: Icon(Icons.bookmark_outline), label: 'Saved'),
        ],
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(child: Text(initials)),
            const SizedBox(width: 12),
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
