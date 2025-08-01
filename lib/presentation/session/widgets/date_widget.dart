import 'package:flutter/material.dart';

class DateWidget extends StatelessWidget {
  const DateWidget({super.key, required this.formattedDate});

  final String formattedDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Date:', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(formattedDate, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
