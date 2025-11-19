import 'package:flutter/material.dart';

class FooterItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;

  const FooterItem({
    super.key,
    required this.icon,
    required this.label,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.lime.shade400.withOpacity(0.2),
          ),
          padding: const EdgeInsets.all(12),
          child: Icon(icon, color: Colors.lime.shade400, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(color: Colors.green.shade200, fontSize: 10),
        ),
      ],
    );
  }
}
