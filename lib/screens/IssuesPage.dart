import 'package:flutter/material.dart';

class IssuesPage extends StatefulWidget {
  final String title;
  const IssuesPage({super.key, required this.title});

  @override
  State<IssuesPage> createState() => _IssuesPageState();
}

class _IssuesPageState extends State<IssuesPage> {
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
        const SnackBar(content: Text('దయచేసి మీ సమస్యను నమోదు చేయండి')),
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
        elevation: 0,
        title: Text(widget.title),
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
                    
                        const _WhiteChip(
                          text:
                              'కందుకూరు నియోజక వర్గ ప్రజలు\nఎవైనా సమస్యను మీ MLA\nఉగ్ర నరసింహా రెడ్డి గారి దృష్టికి\nతీసుకురావాలి అనుకుంటే\nతెలియజేయండి',
                          fontSize: 16,
                        ),
                        const SizedBox(height: 18),

                        const _WhiteChip(text: 'మీ సమస్య తెలియజేయండి', fontSize: 22),
                        const SizedBox(height: 16),

                        // Green border big input box
                        Container(
                          width: double.infinity,
                          height: 220,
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
                              hintText: 'ఇక్కడ టైప్ చేయండి...',
                              hintStyle: TextStyle(color: Colors.black45),
                              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Submit button (small like screenshot)
                        ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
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