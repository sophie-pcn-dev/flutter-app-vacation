import 'package:flutter/material.dart';

Future<String?> askModal(BuildContext context, String question) {
  return Navigator.push<String>(
    context,
    PageRouteBuilder(
      opaque: false,
      pageBuilder: (context, _, _) {
        return AskModal(question: question);
      },
    ),
  );
}

class AskModal extends StatelessWidget {
  final String question;

  const AskModal({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(question),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, 'ok'),
                      child: const Text('OK'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, 'annuler'),
                      child: const Text('Annuler'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
