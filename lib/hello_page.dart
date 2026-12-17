import 'package:flutter/material.dart';

/// Головний екран зі станом: змінюється вітання.
class HelloPage extends StatefulWidget {
  const HelloPage({super.key});

  @override
  State<HelloPage> createState() => _HelloPageState();
}

class _HelloPageState extends State<HelloPage> {
  static const List<String> _greetings = <String>[
    'Hello, World!',
    'Привіт, світе!',
    'Hallo, Welt!',
  ];

  int _index = 0;

  @override
  void initState() {
    super.initState();
    debugPrint('initState: стан створено');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('didChangeDependencies: залежності змінено');
  }

  @override
  void dispose() {
    debugPrint('dispose: стан знищено');
    super.dispose();
  }

  void _nextGreeting() {
    setState(() {
      _index = (_index + 1) % _greetings.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мій перший Flutter-застосунок'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.flutter_dash, size: 96),
            const SizedBox(height: 16),
            Text(_greetings[_index], style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            const Text('Натисніть кнопку, щоб змінити вітання'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _nextGreeting,
        icon: const Icon(Icons.language),
        label: const Text('Змінити мову'),
      ),
    );
  }
}
