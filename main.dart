import 'package:flutter/material.dart';

void main() {
  runApp(const GabunganApp());
}

// ==========================================
// WIDGET UTAMA (Untuk Handle Theme - No. 4)
// ==========================================
class GabunganApp extends StatefulWidget {
  const GabunganApp({super.key});

  @override
  State<GabunganApp> createState() => _GabunganAppState();
}

class _GabunganAppState extends State<GabunganApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Pertemuan 3',
      theme: ThemeData.light(), // Tema terang
      darkTheme: ThemeData.dark(), // Tema gelap
      themeMode: _themeMode, // Tema yang aktif saat ini
      home: HalamanUtama(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

// ==========================================
// HALAMAN UTAMA (Untuk Handle Quiz - No. 3)
// ==========================================
class HalamanUtama extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HalamanUtama({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _questionIndex = 0;
  int _score = 0;

  // List baru untuk menyimpan riwayat benar/salah
  final List<bool> _answerHistory = [];

  // Data soal dan jawaban
  final List<Map<String, Object>> _questions = [
    {
      'questionText': 'Apa bahasa pemrograman utama untuk Flutter?',
      'answers': [
        {'text': 'Java', 'score': 0},
        {'text': 'Kotlin', 'score': 0},
        {'text': 'Dart', 'score': 1},
        {'text': 'Swift', 'score': 0},
      ],
    },
    {
      'questionText': 'Widget apa yang digunakan untuk layout horizontal?',
      'answers': [
        {'text': 'Column', 'score': 0},
        {'text': 'Row', 'score': 1},
        {'text': 'Stack', 'score': 0},
        {'text': 'Container', 'score': 0},
      ],
    },
    {
      'questionText':
          'Perintah untuk memperbarui UI pada Stateful Widget adalah?',
      'answers': [
        {'text': 'updateUI()', 'score': 0},
        {'text': 'build()', 'score': 0},
        {'text': 'refresh()', 'score': 0},
        {'text': 'setState()', 'score': 1},
      ],
    },
    {
      'questionText': 'Mana yang merupakan widget layout tumpuk?',
      'answers': [
        {'text': 'Stack', 'score': 1},
        {'text': 'Row', 'score': 0},
        {'text': 'Wrap', 'score': 0},
        {'text': 'Align', 'score': 0},
      ],
    },
    {
      'questionText':
          'File apa yang digunakan untuk mengatur dependensi di Flutter?',
      'answers': [
        {'text': 'main.dart', 'score': 0},
        {'text': 'pubspec.yaml', 'score': 1},
        {'text': 'build.gradle', 'score': 0},
        {'text': 'info.plist', 'score': 0},
      ],
    },
  ];

  void _answerQuestion(int score) {
    setState(() {
      _score += score;
      // Simpan true jika skor 1 (benar), false jika 0 (salah)
      _answerHistory.add(score == 1);
      _questionIndex++;
    });
  }

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
      _answerHistory.clear(); // Bersihkan riwayat saat diulang
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz & Theme Toggle'),
        actions: [
          Row(
            children: [
              Icon(widget.isDarkMode ? Icons.dark_mode : Icons.light_mode),
              Switch(
                value: widget.isDarkMode,
                onChanged: widget.onThemeChanged,
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: _questionIndex < _questions.length
          // ==============================
          // TAMPILAN SAAT KUIS BERLANGSUNG
          // ==============================
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Soal ${_questionIndex + 1} dari ${_questions.length}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _questions[_questionIndex]['questionText'] as String,
                    style: const TextStyle(fontSize: 22),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  ...(_questions[_questionIndex]['answers']
                          as List<Map<String, Object>>)
                      .map((answer) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5.0),
                          child: ElevatedButton(
                            onPressed: () =>
                                _answerQuestion(answer['score'] as int),
                            child: Text(answer['text'] as String),
                          ),
                        );
                      })
                      .toList(),
                ],
              ),
            )
          // ==============================
          // TAMPILAN SAAT KUIS SELESAI
          // ==============================
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    'Quiz Selesai!',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Skor Kamu: $_score / ${_questions.length}',
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Review Jawaban:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Divider(),
                  // Menggunakan Expanded agar daftar review bisa di-scroll jika panjang
                  Expanded(
                    child: ListView.builder(
                      itemCount: _questions.length,
                      itemBuilder: (context, index) {
                        bool isCorrect = _answerHistory[index];

                        // Mencari teks jawaban yang benar dari data list
                        var answers =
                            _questions[index]['answers']
                                as List<Map<String, Object>>;
                        String correctAnswer =
                            answers.firstWhere(
                                  (ans) => ans['score'] == 1,
                                )['text']
                                as String;

                        return ListTile(
                          leading: Icon(
                            isCorrect ? Icons.check_circle : Icons.cancel,
                            color: isCorrect ? Colors.green : Colors.red,
                            size: 30,
                          ),
                          title: Text(
                            _questions[index]['questionText'] as String,
                          ),
                          subtitle: Text(
                            isCorrect
                                ? 'Kamu menjawab dengan benar'
                                : 'Jawaban benar: $correctAnswer',
                            style: TextStyle(
                              color: isCorrect ? Colors.green : Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: _resetQuiz,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Ulangi Quiz'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
