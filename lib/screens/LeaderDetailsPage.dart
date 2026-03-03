import 'package:flutter/material.dart';

class LeaderDetailsPage extends StatelessWidget {
  final String title;
  

  const LeaderDetailsPage({
    super.key,
    required this.title,
  
  });

  // Optional: keep default text if you want to reuse quickly
  static const String defaultDetailsText = '''
డాక్టర్ ముక్కు ఉగ్ర నరసింహారెడ్డి హనుమంతునిపాడు మండలం తిమ్మారెడ్డిపల్లి లో ఫిబ్రవరి 8 1973 లో , ముక్కు చిన్న నరసపరెడ్డి రత్తమ్మ గార్లకు జన్మించారు.

దావనగిరి కళాశాలలో MBBS పూర్తి చేసినా తన తండ్రి ముక్కు చిన్న నర్సాపరెడ్డి సర్పంచ్ గాను మరియు తల్లి రత్న  జడ్పిటిసి గార్ల రాజకీయ వారసత్వాన్ని కొనసాగిస్తూ 2000 సంవత్సరం ప్రారంభంలో భారత జాతీయ కాంగ్రెస్ యువజన విభాగంతో తన రాజకీయ ప్రయాణాన్ని ప్రారంభించారు.

ఆయన్ మొదట 2009 ఆంధ్రప్రదేశ్ శాసనసభ ఎన్నికల్లో గెలిచి మొదటిసారి ఎమ్మెల్యేగా ఎన్నికయ్యారు. ఆయన 60,161 ఓట్లు సాధించి, తన సమీప ప్రత్యర్థి, స్వతంత్ర అభ్యర్థి సుంకరి మధు సుధనరావును 2,935 ఓట్ల తేడాతో ఓడించారు.

ఆయన్ 2015లో ప్రకాశం జిల్లా కాంగ్రెస్ కమిటీ అధ్యక్షుడయ్యారు. 2019లో, ఆయన తెలుగుదేశం పార్టీలో చేరారు.

ఆయన్ 2024 ఆంధ్రప్రదేశ్ శాసనసభ ఎన్నికల్లో కనిగిరి అసెంబ్లీ నియోజకవర్గం నుండి తెలుగు దేశం పార్టీకి ప్రాతినిధ్యం వహించి గెలిచారు.

2024లో, ఆయన 107,045 ఓట్లు సాధించి, తన సమీప ప్రత్యర్థి, వైయస్ఆర్ కాంగ్రెస్ పార్టీకి చెందిన దద్దల నారాయణ యాదవ్‌ను 14,604 ఓట్ల తేడాతో ఓడించారు.
''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title), // ✅ title passed
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            defaultDetailsText, // ✅ content passed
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