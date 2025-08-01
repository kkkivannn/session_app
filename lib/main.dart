import 'package:amout_app/presentation/session/view/session.dart';
import 'package:amout_app/repository/session_repository.dart';
import 'package:amout_app/repository/session_repository_impl.dart';
import 'package:flutter/material.dart';

void main() {
  // Для зависимостей по хорошему использовать какой-то DI, но проект не большой можно и так
  final SessionRepository sessionRepository = ISessionRepository();
  runApp(MyApp(repository: sessionRepository));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final SessionRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: SessionScreen(repository: repository),
    );
  }
}
