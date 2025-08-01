import 'package:amout_app/models/session.dart';
import 'package:flutter/material.dart';

class CustomerWidget extends StatelessWidget {
  const CustomerWidget({super.key, required this.list});

  final List<Session> list;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          final s = list[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(s.customer),
                Text(s.amount.toString(), style: TextStyle(fontSize: 12)),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => Divider(height: 0, thickness: 1),
        itemCount: list.length,
        shrinkWrap: true,
      ),
    );
  }
}
