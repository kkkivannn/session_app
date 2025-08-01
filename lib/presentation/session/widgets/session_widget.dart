import 'package:amout_app/helpers/typedefs.dart';
import 'package:amout_app/presentation/session/widgets/customer_widget.dart';
import 'package:amout_app/presentation/session/widgets/date_widget.dart';
import 'package:amout_app/presentation/session/widgets/total_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SessionsWidget extends StatelessWidget {
  const SessionsWidget({super.key, required this.sortedDates, required this.grouped});

  final List<DateTime> sortedDates;
  final GroupedSession grouped;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.separated(
        itemCount: sortedDates.length,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        itemBuilder: (context, index) {
          final date = sortedDates[index];
          final list = grouped[date]!;
          final total = list.fold<int>(0, (sum, s) => sum + s.amount);
          final formattedDate = DateFormat('EEEE, MMMM d, y').format(date);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              DateWidget(formattedDate: formattedDate),
              CustomerWidget(list: list),
              TotalWidget(total: total),
            ],
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 30),
      ),
    );
  }
}
