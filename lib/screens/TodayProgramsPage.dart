import 'package:flutter/material.dart';

class TodayProgramsPage extends StatelessWidget {
  final String title;
  const TodayProgramsPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final programs = <String>[
      '7:30 AM - గ్రామీణ ప్రాంతాల్లో ప్రభుత్వం అందిస్తున్న సంక్షేమ పథకాల గురించి సమీక్ష',
      '8:30 AM - పార్టీ కార్యాలయంలో ఉదయం 8.30 నుంచి 11 వరకు ప్రజలకు అందుబాటులో ఉంటారు',
      '11:15 AM - కందుకూరు మున్సిపాలిటీ అభివృద్ధి కార్యక్రమాల గురించి మున్సిపల్ చైర్మన్ తో సమావేశం',
      '12:00 PM - కందుకూరు పట్టణ అభివృద్ధి కోసం చేపడుతున్న పనులకి శంకుస్థాపన కార్యక్రమం',
      '4:00 PM - కార్యకర్తలతో సమావేశం',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  // ✅ Vertical center
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 0; i < programs.length; i++) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.black12),
                            ),
                            child: Text(
                              programs[i],
                              style: const TextStyle(fontSize: 18, height: 1.4),
                            ),
                          ),
                          if (i != programs.length - 1) const SizedBox(height: 12),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}