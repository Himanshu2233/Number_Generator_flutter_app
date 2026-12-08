import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random _random = Random();
  final int _maxRounds = 10;

  int _firstNumber = 0;
  int _secondNumber = 0;
  int _correctScore = 0;
  int _incorrectScore = 0;
  int _currentRound = 1;
  bool _isGameOver = false;

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  void _generateNumbers() {
    int num1 = _random.nextInt(100) + 1;
    int num2 = _random.nextInt(100) + 1;

    while (num1 == num2) {
      num2 = _random.nextInt(100) + 1;
    }
    setState(() {
      _firstNumber = num1;
      _secondNumber = num2;
    });
  }

  void _handleNumberSelection(int selectedNumber, int otherNumber) {
    if (_isGameOver) return;

    setState(() {
      if (selectedNumber > otherNumber) {
        _correctScore++;
      } else {
        _incorrectScore++;
      }

      if (_currentRound < _maxRounds) {
        _currentRound++;
        _generateNumbers();
      } else {
        _isGameOver = true;
      }
    });
  }

  void _resetGame() {
    setState(() {
      _correctScore = 0;
      _incorrectScore = 0;
      _currentRound = 1;
      _isGameOver = false;
    });
    _generateNumbers();
  }

  String _getResultMessage() {
    if (_correctScore > _incorrectScore) {
      return 'You Win!';
    } else if (_correctScore < _incorrectScore) {
      return 'You Lose!';
    } else {
      return 'It\'s a Tie!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Number Generator Game',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: .spaceEvenly,
          children: [
            const Text(
              "Pick the Greater Number (1 - 100)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            Text(
              _isGameOver
                  ? 'Game Completed ($_maxRounds/$_maxRounds)'
                  : 'Round: $_currentRound / $_maxRounds',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                _buildNumberButton(
                  number: _firstNumber,
                  onTap: () =>
                      _handleNumberSelection(_firstNumber, _secondNumber),
                ),
                _buildNumberButton(
                  number: _secondNumber,
                  onTap: () =>
                      _handleNumberSelection(_secondNumber, _firstNumber),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
              ),
              child: Column(
                children: [
                  const Text(
                    'Result',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Correct : $_correctScore',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Incorrect : $_incorrectScore',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_isGameOver) ...[
                    const SizedBox(height: 20),
                    Text(
                      _getResultMessage(),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: _correctScore >= _incorrectScore
                            ? Colors.blue.shade800
                            : Colors.red.shade800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _resetGame,
                      icon: const Icon(Icons.refresh),
                      label: const Text(
                        'Reset Game',
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberButton({
    required int number,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 120,
      height: 120,
      child: ElevatedButton(
        onPressed: _isGameOver ? null : onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Colors.black87, width: 2),
          ),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 4,
        ),
        child: Text(
          '$number',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
