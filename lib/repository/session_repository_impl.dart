import 'package:amout_app/models/session.dart';
import 'package:amout_app/repository/session_repository.dart';


final class ISessionRepository implements SessionRepository {
  @override
  Future<List<Session>> fetch() async {
    // Немного модифицировал метод добавив задержку, чтобы была видна загрузка
    return await Future.delayed(
      const Duration(seconds: 2),
      () => [
        Session(date: DateTime(2025, 7, 1), customer: 'Customer A', amount: 100),
        Session(date: DateTime(2025, 7, 1), customer: 'Customer B', amount: 200),
        Session(date: DateTime(2025, 7, 1), customer: 'Customer C', amount: 300),
        Session(date: DateTime(2025, 7, 2), customer: 'Customer D', amount: 400),
        Session(date: DateTime(2025, 7, 2), customer: 'Customer E', amount: 500),
        Session(date: DateTime(2025, 7, 2), customer: 'Customer F', amount: 600),
        Session(date: DateTime(2025, 7, 2), customer: 'Customer A', amount: 700),
        Session(date: DateTime(2025, 7, 3), customer: 'Customer B', amount: 800),
      ],
    );
  }
}
