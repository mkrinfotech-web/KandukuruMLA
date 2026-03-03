import 'package:flutter/material.dart';
import 'package:kandkuru_mla/screens/LeaderDetailsPage.dart';
import 'package:kandkuru_mla/screens/TodayProgramsPage.dart';
import 'package:kandkuru_mla/screens/DevelopmentProgramsPage.dart';
import 'package:kandkuru_mla/screens/GovtSchemesPage.dart';
import 'package:kandkuru_mla/screens/IssuesPage.dart';
import 'package:kandkuru_mla/screens/FeedbackPage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_HomeItem>[
      _HomeItem(
        title: 'ముక్కు ఉగ్గనరసింహా రెడ్డి',
        onTap: () => _open(context, const LeaderDetailsPage(title: 'ముక్కు ఉగ్గనరసింహా రెడ్డి')),
      ),
      _HomeItem(
        title: 'ఈ రోజు ( ప్రత్యక్ష ప్రసారం )',
        onTap: () => _open(context, const TodayProgramsPage(title: 'ఈ రోజు ( ప్రత్యక్ష ప్రసారం )')),
      ),
      _HomeItem(
        title: 'అభివృద్ధి కార్యక్రమాలు',
        onTap: () => _open(context, const DevelopmentProgramsPage(title: 'అభివృద్ధి కార్యక్రమాలు')),
      ),
      _HomeItem(
        title: 'ప్రభుత్వ పథకాలు',
        onTap: () => _open(context, const GovtSchemesPage(title: 'ప్రభుత్వ పథకాలు')),
      ),
      _HomeItem(
        title: 'సమస్యలు, పరిష్కారాలు',
        onTap: () => _open(context, const IssuesPage(title: 'సమస్యలు, పరిష్కారాలు')),
      ),
      _HomeItem(
        title: 'ప్రజాభిప్రాయం',
        onTap: () => _open(context, const FeedbackPage(title: 'ప్రజాభిప్రాయం')),
      ),
      
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ✅ Full background image
          const Image(
            image: AssetImage('assets/images/background_kandukuru.jpeg'),
            fit: BoxFit.cover,
          ),

          // ✅ Optional dark overlay (remove if you don't want)
          Container(color: Colors.black.withOpacity(0.12)),

          // ✅ Buttons on top + vertically centered
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (int i = 0; i < items.length; i++) ...[
                              _PillButton(
                                title: items[i].title,
                                onTap: items[i].onTap,
                              ),
                              if (i != items.length - 1) const SizedBox(height: 22),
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
        ],
      ),
    );
  }

  static void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _PillButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _PillButton({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF2C200), // ✅ yellow always visible
      shape: const StadiumBorder(),
      elevation: 4,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          alignment: Alignment.center,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeItem {
  final String title;
  final VoidCallback onTap;

  _HomeItem({required this.title, required this.onTap});
}

class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ),
    );
  }
}