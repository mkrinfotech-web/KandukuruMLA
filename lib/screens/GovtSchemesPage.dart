import 'package:flutter/material.dart';

class GovtSchemesPage extends StatelessWidget {
  final String title; 
  const GovtSchemesPage({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    final items = <String>[
      'ప్రభుత్వ పథకాలు',
      'NTR భరోసా పెంచను',
      'తల్లికి వందనం',
      'ఆడబిడ్డ నిధి',
      'దీపం',
      'అన్నదాత సుఖీభవ',
      'అన్న క్యాంటీన్',
      'ఫ్రీ శక్తి',
      'NTR విద్యోన్నతి',
      'పెళ్లి కానుక',
      'యువశక్తి',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('ప్రభుత్వ పథకాలు'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  // ✅ vertical center
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (final text in items) ...[
                          _FullWidthChip(text: text),
                          const SizedBox(height: 14),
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

class _FullWidthChip extends StatelessWidget {
  final String text;
  const _FullWidthChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // ✅ full width
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.yellow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center, // ✅ center text
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
    );
  }
}