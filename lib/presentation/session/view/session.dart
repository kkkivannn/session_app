import 'package:amout_app/helpers/typedefs.dart';
import 'package:amout_app/models/session.dart';
import 'package:amout_app/presentation/session/widgets/session_widget.dart';
import 'package:amout_app/repository/session_repository.dart';
import 'package:flutter/material.dart';

class SessionScreen extends StatelessWidget {
  const SessionScreen({super.key, required this.repository});

  final SessionRepository repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3E3E5),
      body: FutureBuilder<List<Session>>(
        future: repository.fetch(),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return const Center(child: CircularProgressIndicator());
            case ConnectionState.done:
              final List<Session> sessions = snapshot.data!;
              // Нужно для группировки дат
              final GroupedSession groupedDates = {};

              // Прохожусь по сессиям и беру их дату для группировки
              // Проверяю, есть ли такая дата в мапе, если нет то добавляю туда дату с таким ключем
              // и пустым массивом, также добавляю в этот пустой массив сессию
              for (final session in sessions) {
                final date = session.date;
                groupedDates.putIfAbsent(date, () => []).add(session);
              }

              // Сортировка массива
              final sortedDates = groupedDates.keys.toList()..sort();

              return SessionsWidget(sortedDates: sortedDates, grouped: groupedDates);
            default:
              return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
