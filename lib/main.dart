import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  home: AggabaoQuizApp(),
  debugShowCheckedModeBanner: false,
));

class AggabaoQuizApp extends StatefulWidget {
  const AggabaoQuizApp({super.key});

  @override
  State<AggabaoQuizApp> createState() => _AggabaoQuizAppState();
}

enum AppState { start, quiz, result }

class _AggabaoQuizAppState extends State<AggabaoQuizApp> {
  AppState _screenState = AppState.start;
  int _questionIndex = 0;
  int _totalScore = 0;
  final List<int> _scoreHistory = [];

  // Professional Emerald Color Palette
  final Color primaryEmerald = const Color(0xFF065F46);
  final Color accentMint = const Color(0xFFD1FAE5);
  final Color slateBg = const Color(0xFFF8FAFC);

  final List<Map<String, Object>> _questions = const [
    {
      'questionText': 'How do you handle a stressful day?',
      'answers': [
        {'text': 'Go for a run or hit the gym', 'score': 10},
        {'text': 'Talk it out with a close friend', 'score': 7},
        {'text': 'Listen to music and recharge alone', 'score': 3},
        {'text': 'Sleep it off', 'score': 5},
      ],
    },
    {
      'questionText': 'What kind of movies do you prefer?',
      'answers': [
        {'text': 'High-octane Action/Adventure', 'score': 10},
        {'text': 'Meaningful Documentaries', 'score': 5},
        {'text': 'Complex Psych-Thrillers', 'score': 3},
        {'text': 'Heartwarming Comedies', 'score': 7},
      ],
    },
    {
      'questionText': 'Pick your ideal vacation spot:',
      'answers': [
        {'text': 'A bustling mega-city like Tokyo', 'score': 10},
        {'text': 'A quiet cabin in the woods', 'score': 3},
        {'text': 'A tropical beach resort', 'score': 7},
        {'text': 'A historical tour through Europe', 'score': 5},
      ],
    },
    {
      'questionText': 'In a group project, what is your role?',
      'answers': [
        {'text': 'The Leader: I take charge', 'score': 10},
        {'text': 'The Creative: I provide the ideas', 'score': 7},
        {'text': 'The Researcher: I gather the facts', 'score': 3},
        {'text': 'The Supporter: I help finish the work', 'score': 5},
      ],
    },
    {
      'questionText': 'How do you approach new technology?',
      'answers': [
        {'text': 'I buy it on release day!', 'score': 10},
        {'text': 'I wait for reviews first', 'score': 7},
        {'text': 'I only upgrade when I have to', 'score': 3},
        {'text': 'I prefer the traditional way', 'score': 1},
      ],
    },
  ];

  void _startQuiz() => setState(() => _screenState = AppState.quiz);

  void _answerQuestion(int score) {
    setState(() {
      _scoreHistory.add(score);
      _totalScore += score;
      if (_questionIndex < _questions.length - 1) {
        _questionIndex++;
      } else {
        _screenState = AppState.result;
      }
    });
  }

  void _goBack() {
    if (_questionIndex > 0) {
      int lastScore = _scoreHistory.removeLast();
      setState(() {
        _totalScore -= lastScore;
        _questionIndex--;
      });
    }
  }

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
      _scoreHistory.clear();
      _screenState = AppState.start;
    });
  }

  String get _interpretation {
    if (_totalScore >= 40) return "The Strategic Visionary\nYou lead with confidence and thrive on high-stakes challenges.";
    if (_totalScore >= 25) return "The Collaborative Catalyst\nYou excel at bringing people together and finding common ground.";
    if (_totalScore >= 15) return "The Analytical Architect\nYou value precision, logic, and a quiet environment for deep work.";
    return "The Mindful Original\nYou are introspective, creative, and value personal authenticity above all.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: slateBg,
      body: SafeArea(
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: _buildCurrentScreen(),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_screenState) {
      case AppState.start: return _buildStartScreen();
      case AppState.quiz: return _buildQuizScreen();
      case AppState.result: return _buildResultScreen();
    }
  }

  Widget _buildStartScreen() {
    return Column(
      key: const ValueKey('start'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: accentMint, shape: BoxShape.circle),
          child: Icon(Icons.analytics_rounded, size: 80, color: primaryEmerald),
        ),
        const SizedBox(height: 30),
        Text(
          "Aggabao",
          style: TextStyle(fontSize: 16, letterSpacing: 4, fontWeight: FontWeight.w300, color: primaryEmerald),
        ),
        const Text(
          "Personality Assessment",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
          child: Text(
            "A comprehensive evaluation designed to identify your core behavioral drivers.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.blueGrey, height: 1.5),
          ),
        ),
        const SizedBox(height: 30),
        ElevatedButton(
          onPressed: _startQuiz,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryEmerald,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
          child: const Text("Begin Evaluation", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildQuizScreen() {
    double progress = (_questionIndex + 1) / _questions.length;

    return Container(
      key: ValueKey(_questionIndex),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: primaryEmerald.withValues(alpha: 0.1),
              color: primaryEmerald,
              minHeight: 8,
            ),
          ),
          const Spacer(),
          Text(
            "SECTION 01 • QUESTION ${_questionIndex + 1}",
            style: TextStyle(color: primaryEmerald, fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Text(
            _questions[_questionIndex]['questionText'] as String,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
          ),
          const SizedBox(height: 40),
          ...(_questions[_questionIndex]['answers'] as List<Map<String, Object>>).map((answer) {
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _answerQuestion(answer['score'] as int),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(20),
                  side: BorderSide(color: primaryEmerald.withValues(alpha: 0.2), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  backgroundColor: Colors.white,
                  foregroundColor: primaryEmerald,
                ),
                child: Text(answer['text'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
            );
          }).toList(),
          const Spacer(),
          if (_questionIndex > 0)
            TextButton.icon(
              onPressed: _goBack,
              icon: const Icon(Icons.keyboard_backspace, size: 20),
              label: const Text("PREVIOUS"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.blueGrey,
                textStyle: const TextStyle(letterSpacing: 2), // CORRECT WAY
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    return Padding(
      key: const ValueKey('result'),
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.verified_rounded, size: 70, color: primaryEmerald),
          const SizedBox(height: 20),
          const Text("EVALUATION PROFILE", style: TextStyle(letterSpacing: 2, color: Colors.blueGrey, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: primaryEmerald.withValues(alpha: 0.1)),
                boxShadow: [BoxShadow(color: primaryEmerald.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10))]
            ),
            child: Text(
              _interpretation,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryEmerald, height: 1.5),
            ),
          ),
          const SizedBox(height: 60),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _resetQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryEmerald,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text("Return to Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}