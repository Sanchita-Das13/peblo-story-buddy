import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:confetti/confetti.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Peblo Story Buddy',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const StoryBuddyScreen(),
    );
  }
}

class StoryBuddyScreen extends StatefulWidget {
  const StoryBuddyScreen({super.key});

  @override
  State<StoryBuddyScreen> createState() => _StoryBuddyScreenState();
}

class _StoryBuddyScreenState extends State<StoryBuddyScreen> {
  final FlutterTts flutterTts = FlutterTts();
  late ConfettiController _confettiController;

  bool showQuiz = false;
  bool isReading = false;
  bool isCorrect = false;

  int score = 0;

  String resultMessage = "";

  final String story =
      "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods. "
      "Pip searched near sparkling flowers, crossed a tiny wooden bridge, and followed the songs of friendly birds. "
      "Along the way, he helped a squirrel collect acorns and rescued a butterfly trapped in a bush. "
      "Finally, beside a crystal-clear stream, Pip spotted his shiny blue gear glowing in the sunlight. "
      "With a happy beep, he picked it up and thanked all his new friends for their help.";

  final Map<String, dynamic> quizData = {
    "question": "Where did Pip finally find his shiny blue gear?",
    "options": [
      "Under a tree",
      "Beside a crystal-clear stream",
      "Inside a cave",
      "On a mountain",
      "Near a castle"
    ],
    "answer": "Beside a crystal-clear stream"
  };

  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 4));

    flutterTts.setCompletionHandler(() {
      setState(() {
        isReading = false;
        showQuiz = true;
      });
    });
  }

  Future<void> readStory() async {
    setState(() {
      isReading = true;
      showQuiz = false;
      isCorrect = false;
      resultMessage = "";
    });

    await flutterTts.speak(story);
  }

  void checkAnswer(String answer) {
    if (answer == quizData["answer"]) {
      _confettiController.play();

      setState(() {
        isCorrect = true;
        score += 10;

        resultMessage =
            "🎉 Amazing! You helped Pip find his gear!\n\n🏆 Story Buddy Champion!";
      });
    } else {
      setState(() {
        resultMessage =
            "🤔 Oops! That's not correct.\nTry again and help Pip!";
      });
    }
  }

  @override
  void dispose() {
    flutterTts.stop();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Peblo Story Buddy",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Text(
                "⭐ $score",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.orange.shade100,
                    child: Icon(
                      isCorrect
                          ? Icons.sentiment_very_satisfied
                          : Icons.smart_toy,
                      size: 80,
                      color: Colors.deepOrange,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        story,
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: isReading ? null : readStory,
                    icon: isReading
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.volume_up),
                    label: Text(
                      isReading
                          ? "Reading Story..."
                          : "Read Me a Story",
                      style: const TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  if (showQuiz)
                    Card(
                      color: Colors.lightBlue.shade50,
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const Text(
                              "🧠 Quiz Time!",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Text(
                              quizData["question"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            ...(quizData["options"] as List<String>)
                                .map(
                                  (option) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                        ),
                                        onPressed: () =>
                                            checkAnswer(option),
                                        child: Text(
                                          option,
                                          style: const TextStyle(
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),

                            const SizedBox(height: 20),

                            Text(
                              resultMessage,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isCorrect
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality:
                  BlastDirectionality.explosive,
              shouldLoop: false,
            ),
          ),
        ],
      ),
    );
  }
}