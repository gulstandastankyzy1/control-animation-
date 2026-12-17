import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: AnimationControlScreen()),
  );
}

class AnimationControlScreen extends StatefulWidget {
  const AnimationControlScreen({super.key});

  @override
  State<AnimationControlScreen> createState() => _AnimationControlScreenState();
}

class _AnimationControlScreenState extends State<AnimationControlScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _offsetAnimation;
  String _statusText = 'idle (0.00)';
  String _lastEvent = 'Ожидание действий';

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    _offsetAnimation = Tween<double>(begin: -100, end: 100).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.addListener(() {
      setState(() {
        _statusText =
            'value: ${_controller.value.toStringAsFixed(2)} | ${_controller.status.name}';
      });
    });

    _controller.addStatusListener((status) {
      setState(() {
        if (status == AnimationStatus.completed) {
          _lastEvent = 'Дошла до конца (completed)';
        } else if (status == AnimationStatus.dismissed) {
          _lastEvent = 'Вернулась в начало (dismissed)';
        } else if (status == AnimationStatus.forward) {
          _lastEvent = 'Идёт вперёд (forward)';
        } else if (status == AnimationStatus.reverse) {
          _lastEvent = 'Идёт назад (reverse)';
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('19.2 Контроль за ходом анимации')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_statusText, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text(
              _lastEvent,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            AnimatedBuilder(
              animation: _offsetAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(_offsetAnimation.value, 0),
                  child: child,
                );
              },
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.bolt, color: Colors.white, size: 32),
              ),
            ),
            const SizedBox(height: 28),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _controller.forward(),
                  child: const Text('forward()'),
                ),
                ElevatedButton(
                  onPressed: () => _controller.reverse(),
                  child: const Text('reverse()'),
                ),
                OutlinedButton(
                  onPressed: () => _controller.animateTo(0.5),
                  child: const Text('animateTo(0.5)'),
                ),
                OutlinedButton(
                  onPressed: () => _controller.animateBack(0.0),
                  child: const Text('animateBack(0.0)'),
                ),
                OutlinedButton(
                  onPressed: () => _controller.fling(velocity: 2.0),
                  child: const Text('fling(2.0)'),
                ),
                TextButton(
                  onPressed: () => _controller.stop(),
                  child: const Text('stop()'),
                ),
                TextButton(
                  onPressed: () => _controller.reset(),
                  child: const Text('reset()'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}