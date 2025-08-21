import 'package:flutter/material.dart';
import 'package:english_words/english_words.dart';

void main() => runApp(const StartupNameApp());

class StartupNameApp extends StatelessWidget {
  const StartupNameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Startup Name Generator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const WordGeneratorScreen(),
    );
  }
}
// another class
class WordGeneratorScreen extends StatefulWidget {
  const WordGeneratorScreen({super.key});

  @override
  State<WordGeneratorScreen> createState() => _WordGeneratorScreenState();
}

class _WordGeneratorScreenState extends State<WordGeneratorScreen> {
  final List<WordPair> _wordSuggestions = [];
  final Set<WordPair> _savedSuggestions = {};
  final TextStyle _wordStyle = const TextStyle(fontSize: 18);

  void _navigateToSaved() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          final savedTiles = _savedSuggestions.map(
            (pair) => ListTile(
              title: Text(pair.asPascalCase, style: _wordStyle),
            ),
          );
          final dividedTiles = savedTiles.isNotEmpty
              ? ListTile.divideTiles(context: context, tiles: savedTiles).toList()
              : <Widget>[];

          return Scaffold(
            appBar: AppBar(title: const Text('Saved Suggestions')),
            body: ListView(children: dividedTiles),
          );
        },
      ),
    );
  }

  Widget _buildSuggestionTile(WordPair pair) {
    final bool isAlreadySaved = _savedSuggestions.contains(pair);

    return ListTile(
      title: Text(pair.asPascalCase, style: _wordStyle),
      trailing: Icon(
        isAlreadySaved ? Icons.favorite : Icons.favorite_border,
        color: isAlreadySaved ? Colors.red : null,
        semanticLabel: isAlreadySaved
            ? 'Remove from saved'
            : 'Save this suggestion',
      ),
      onTap: () {
        setState(() {
          if (isAlreadySaved) {
            _savedSuggestions.remove(pair);
          } else {
            _savedSuggestions.add(pair);
          }
        });
      },
    );
  }

  Widget _buildSuggestionList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        if (index.isOdd) return const Divider();

        final wordIndex = index ~/ 2;
        if (wordIndex >= _wordSuggestions.length) {
          _wordSuggestions.addAll(generateWordPairs().take(10));
        }

        return _buildSuggestionTile(_wordSuggestions[wordIndex]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Startup Name Generator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            tooltip: 'Saved Suggestions',
            onPressed: _navigateToSaved,
          ),
        ],
      ),
      body: _buildSuggestionList(),
    );
  }
}
