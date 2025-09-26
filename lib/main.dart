import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MoodModel(),
      child: const MyApp(),
    ),
  );
}

// Model maps a mood to a label and an asset image path.
class MoodModel with ChangeNotifier {
  Mood _mood = Mood.current; // start on your custom image
  Mood get mood => _mood;

  void setMood(Mood newMood) {
    if (_mood == newMood) return;
    _mood = newMood;
    notifyListeners();
  }

  String get label {
    switch (_mood) {
      case Mood.current:
        return 'Current';
      case Mood.happy:
        return 'Happy';
      case Mood.sad:
        return 'Sad';
      case Mood.excited:
        return 'Excited';
    }
  }

  String get assetPath {
    switch (_mood) {
      case Mood.current:
        return 'assets/moods/current.png';
      case Mood.happy:
        return 'assets/moods/happy.png';
      case Mood.sad:
        return 'assets/moods/sad.png';
      case Mood.excited:
        return 'assets/moods/excited.png';
    }
  }
}

enum Mood { current, happy, sad, excited }

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final model = context.watch<MoodModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mood Toggle Challenge')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('How are you feeling?', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 24),

              // Current mood image
              Semantics(
                label: 'Current mood: ${model.label}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    model.assetPath,
                    width: 160,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image_not_supported, size: 120),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              Text('Current: ${model.label}', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 32),

              const MoodButtons(),
            ],
          ),
        ),
      ),
    );
  }
}

class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});
  @override
  Widget build(BuildContext context) {
    final model = context.read<MoodModel>(); // listen: false
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: () => model.setMood(Mood.current),
          icon: const Icon(Icons.image),
          label: const Text('Use Current'),
        ),
        ElevatedButton.icon(
          onPressed: () => model.setMood(Mood.happy),
          icon: const Icon(Icons.sentiment_satisfied_alt),
          label: const Text('Happy'),
        ),
        ElevatedButton.icon(
          onPressed: () => model.setMood(Mood.sad),
          icon: const Icon(Icons.sentiment_dissatisfied),
          label: const Text('Sad'),
        ),
        ElevatedButton.icon(
          onPressed: () => model.setMood(Mood.excited),
          icon: const Icon(Icons.celebration),
          label: const Text('Excited'),
        ),
      ],
    );
  }
}
