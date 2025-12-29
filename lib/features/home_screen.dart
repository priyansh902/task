import 'package:cancer_awareness_web/features/awerness_cards.dart';
import 'package:cancer_awareness_web/features/contact_form.dart';
import 'package:cancer_awareness_web/features/hero_section.dart';
import 'package:cancer_awareness_web/features/quote_section.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            AwarenessCards(),
            QuoteSection(),
            ContactFormSection(),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
