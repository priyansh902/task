import 'package:cancer_awareness_web/features/quote.dart';
import 'package:cancer_awareness_web/features/quote_service.dart';
import 'package:flutter/material.dart';
class QuoteSection extends StatelessWidget {
  const QuoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          const Text(
            "Words of Hope",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          FutureBuilder<Quote>(
            future: QuoteService.fetchQuote(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }
              if (snapshot.hasError) {
                return const Text("Failed to load quote");
              }
              return Column(
                children: [
                  Text(
                    '"${snapshot.data!.content}"',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 18, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 8),
                  Text("- ${snapshot.data!.author}")
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
