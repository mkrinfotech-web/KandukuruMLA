import 'package:flutter/material.dart';

class DevelopmentProgramsPage extends StatelessWidget {
  final String title;
  const DevelopmentProgramsPage({super.key, required this.title});

  static const String content = '''
కందుకూరు నియోజకవర్గంలో అభివృద్ధి కార్యక్రమాలు విస్తృతంగా జరుగుతున్నాయి. ఈ కార్యక్రమాలు ప్రజల జీవన ప్రమాణాలను మెరుగుపరచడానికి, మౌలిక సదుపాయాలను అభివృద్ధి చేయడానికి మరియు సమాజంలో సమానత్వాన్ని పెంచడానికి దోహదపడుతున్నాయి.''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('అభివృద్ధి కార్యక్రమాలు'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 18,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}