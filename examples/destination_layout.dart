import 'package:flutter/material.dart';

void main() => runApp(const LayoutApp());

class LayoutApp extends StatelessWidget {
  const LayoutApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(title: const Text('Explore destinations')),
      body: const Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: SizedBox(
            width: 340, // Try 210, then hot reload.
            child: DestinationCard(useExpanded: true, useWrap: true),
          ),
        ),
      ),
    ),
  );
}

class DestinationCard extends StatelessWidget {
  final bool useExpanded;
  final bool useWrap;

  const DestinationCard({super.key, required this.useExpanded, required this.useWrap});

  @override
  Widget build(BuildContext context) {
    final title = Text('Mountain escape at sunrise',
      style: Theme.of(context).textTheme.titleMedium);
    const chips = [
      Chip(label: Text('Outdoor')),
      Chip(label: Text('Hiking')),
      Chip(label: Text('Photography')),
    ];
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 136,
                width: double.infinity,
                child: Image.asset('assets/layout-landscape.png', fit: BoxFit.cover),
              ),
              const Positioned(
                top: 12,
                right: 12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text('Weekend', style: TextStyle(color: Colors.black87)),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    if (useExpanded) Expanded(child: title) else title,
                    const SizedBox(width: 8),
                    const Icon(Icons.favorite_border),
                  ],
                ),
                const SizedBox(height: 8),
                if (useWrap)
                  const Wrap(spacing: 6, runSpacing: 6, children: chips)
                else
                  const Row(children: [
                    Chip(label: Text('Outdoor')),
                    SizedBox(width: 6),
                    Chip(label: Text('Hiking')),
                    SizedBox(width: 6),
                    Chip(label: Text('Photography')),
                  ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
