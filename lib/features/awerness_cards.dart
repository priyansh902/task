import 'package:flutter/material.dart';

class AwarenessCards extends StatelessWidget {
  const AwarenessCards({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text(
            "Why Awareness Matters",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _card(
                Icons.favorite,
                "Early Detection",
                "Early diagnosis increases survival rates significantly.",
                isMobile,
              ),
              _card(
                Icons.group,
                "Community Support",
                "No one should fight cancer alone.",
                isMobile,
              ),
              _card(
                Icons.medical_services,
                "Access to Care",
                "Spreading information saves lives.",
                isMobile,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _card(IconData icon, String title, String desc, bool isMobile) {
    return SizedBox(
      width: isMobile ? double.infinity : 300,
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(icon, size: 40, color: Colors.pink),
              const SizedBox(height: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(desc, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
