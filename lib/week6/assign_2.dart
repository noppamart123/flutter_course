import 'dart:async';
import 'package:flutter/material.dart';

class Assign2 extends StatefulWidget {
  const Assign2({super.key});

  @override
  State<Assign2> createState() => _Assign2State();
}

class _Assign2State extends State<Assign2> {
  static const double _startTime = 1.00; // seconds
  static const Duration _tick = Duration(milliseconds: 10);

  double _timeLeft = _startTime;
  int _clicks = 0;
  bool _running = false;
  Timer? _timer;

  void _startGame() {
    _timer?.cancel();
    setState(() {
      _timeLeft = _startTime;
      _clicks = 0;
      _running = true;
    });

    _timer = Timer.periodic(_tick, (t) {
      setState(() {
        _timeLeft = (_timeLeft - 0.01).clamp(0.0, _startTime);
        if (_timeLeft <= 0.0) {
          _running = false;
          _timer?.cancel();
        }
      });
    });
  }

  void _addClick() {
    if (!_running) return;
    setState(() => _clicks++);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color green = Color(0xFF7ED957);
    const Color pillBorder = Color(0xFFE5E5E5);
    const Color timeColor = Color(0xFFE76E6E);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F1F6),
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFF444444), width: 1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Time on top
              Text(
                _timeLeft.toStringAsFixed(2),
                style: const TextStyle(
                  color: timeColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              // Click count
              Text(
                'Click = $_clicks',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              // Buttons row
              Row(
                children: [
                  // Click button (enabled only when running)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _running ? _addClick : null,
                      icon: const Icon(Icons.touch_app_rounded, size: 18),
                      label: const Text('Click'),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: green,
                        disabledBackgroundColor: green.withOpacity(0.45),
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Play/Restart button (always enabled)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _startGame,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('PLAY'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.pinkAccent,
                        side: const BorderSide(color: pillBorder),
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
