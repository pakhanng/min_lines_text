import 'package:flutter/material.dart';
import 'package:min_lines_text/min_lines_text.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'min_lines_text',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('min_lines_text')),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text('Text: card heights differ'),
              _CardRow(useMinLines: false),
              Text('MinLinesText(minLines: 2): cards line up'),
              _CardRow(useMinLines: true),
            ],
          ),
        ),
      ),
    );
  }
}

const _titles = ['City pass', 'Two-day museum and harbour cruise combo ticket'];

class _CardRow extends StatelessWidget {
  const _CardRow({required this.useMinLines});

  final bool useMinLines;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        for (final title in _titles)
          Expanded(
            child: Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    if (useMinLines)
                      MinLinesText(
                        title,
                        minLines: 2,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      )
                    else
                      Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const Text(
                      r'From $25',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
