import 'package:accessibility_demo_flutter/widgets/info_card.dart';
import 'package:flutter/material.dart';

import 'widgets/sec_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Accessibility Widgets'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SecTitle( text: 'Semantics',),
          InfoCard(
            title: 'Add custom accessibility description',
            description:
            'Semantics lets you define how screen readers describe your widget. '
                'Here the icon button has no visible text, so we provide a meaningful label.',
            child: Semantics(
              label: 'Delete image',
              button: true,
              child: IconButton(
                icon: const Icon(Icons.delete, size: 42),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(height: 20),

          SecTitle(text:'ExcludeSemantics'),
          InfoCard(
            title: 'Remove duplicated child semantics',
            description:
            'Without ExcludeSemantics, the screen reader would read both the icon and '
                'the text inside the button. This widget removes child semantics so the '
                'parent description is read only once.',
            child: Semantics(
              label: 'Send message',
              button: true,
              child: ExcludeSemantics(
                child: FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send),
                  label: const Text('Send'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          SecTitle(text:'MergeSemantics'),
          InfoCard(
            title: 'Merge multiple widgets into one node',
            description:
            'MergeSemantics combines several widgets into a single accessibility node. '
                'The title and price are read as one sentence instead of two separate elements.',
            child: MergeSemantics(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Men T-Shirt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),
                    Text('Price: \$150'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
