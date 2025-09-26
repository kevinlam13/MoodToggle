import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MoodModel(),
      child: const MyApp(),
    ),
  );
}

// Mood Model - The "Brain" of our app
class MoodModel with ChangeNotifier {
  String _currentMood = '😊 use your own img here ';
  String get currentMood => _currentMood;

  void setHappy() {
    _currentMood = '😊 use your own img here ';
    notifyListeners();
  }

  void setSad() {
    _currentMood = '😢 use your own img here ';
    notifyListeners();
  }

  void setExcited() {
    _currentMood = '🎉 use your own img here ';
    notifyListeners();
  }
}

// Main App Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Toggle Challenge')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('How are you feeling?', style: TextStyle(fontSize: 24)),
            SizedBox(height: 30),
            MoodDisplay(),
            SizedBox(height: 50),
            MoodButtons(),
          ],
        ),
      ),
    );
  }
}

// Widget that displays the current mood
class MoodDisplay extends StatelessWidget {
  const MoodDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, _) {
        return Text(
          moodModel.currentMood,
          style: const TextStyle(fontSize: 100),
        );
      },
    );
  }
}

// Widget with buttons to change the mood
class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final mood = Provider.of<MoodModel>(context, listen: false);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: mood.setHappy,
          child: const Text('Happy 😊 use your own img here '),
        ),
        ElevatedButton(
          onPressed: mood.setSad,
          child: const Text('Sad 😢 use your own img here '),
        ),
        ElevatedButton(
          onPressed: mood.setExcited,
          child: const Text('Excited 🎉 use your own img here '),
        ),
      ],
    );
  }
}
