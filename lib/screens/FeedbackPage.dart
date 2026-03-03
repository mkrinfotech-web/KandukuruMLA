import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
    final String title;
  const FeedbackPage({super.key, required this.title});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('దయచేసి మీ అభిప్రాయం నమోదు చేయండి')),
      );
      return;
    }

    // TODO: API / Firebase / WhatsApp / Email send logic here.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Submitted Successfully')),
    );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: Text(widget.title),
        elevation: 0,
      ),
      body: SafeArea(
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
                      
                        const SizedBox(height: 14),

                        const _WhiteChip(
                          text: 'ఎమ్మెల్యే గారి పరిపాలన గురించి మీ అభిప్రాయాలను\nతెలియజేయగలరు',
                          fontSize: 18,
                        ),
                        const SizedBox(height: 18),

                        // Big box
                        Container(
                          width: double.infinity,
                          height: 260,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF00FFB2), width: 5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextField(
                            controller: _controller,
                            maxLines: null,
                            expands: true,
                            textAlignVertical: TextAlignVertical.top,
                            style: const TextStyle(color: Colors.black, fontSize: 18),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'మీ అభిప్రాయం ఇక్కడ టైప్ చేయండి...',
                              hintStyle: TextStyle(color: Colors.black45),
                              
                              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Submit button (big like screenshot)
                        ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 46, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                          ),
                        ),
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

class _WhiteChip extends StatelessWidget {
  final String text;
  final double fontSize;

  const _WhiteChip({required this.text, this.fontSize = 18});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          color: Colors.black,
          height: 1.25,
        ),
      ),
    );
  }
}