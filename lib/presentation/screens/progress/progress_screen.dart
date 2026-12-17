import 'package:flutter/material.dart';

const double _maxProgressValue = 1.0;
const int _totalSteps = 50;
const Color _progressBarBackground = Colors.black45;

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  static const name = 'progress_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress Indicators')),
      body: const _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        spacing: 20,
        children: [
          Text('Circular Progress Indicator'),
          CircularProgressIndicator(
            strokeWidth: 2,
            backgroundColor: _progressBarBackground,
          ),
          Text('Linear and Circular Progress Bar'),
          _StreamProgressIndicator(),
        ],
      ),
    );
  }
}

class _StreamProgressIndicator extends StatefulWidget {
  const _StreamProgressIndicator();

  @override
  State<_StreamProgressIndicator> createState() =>
      _StreamProgressIndicatorState();
}

class _StreamProgressIndicatorState extends State<_StreamProgressIndicator> {
  final Stream<double> _progress = Stream.periodic(
    const Duration(milliseconds: 300),
    (step) => step / _totalSteps,
  ).takeWhile((progressValue) => progressValue <= _maxProgressValue);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _progress,
      builder: (context, asyncSnapshot) {
        final progressValue = asyncSnapshot.data ?? 0.0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                value: progressValue,
                strokeWidth: 2,
                backgroundColor: _progressBarBackground,
              ),
              Expanded(child: LinearProgressIndicator(value: progressValue)),
            ],
          ),
        );
      },
    );
  }
}
