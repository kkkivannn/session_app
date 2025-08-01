import 'package:amout_app/models/session.dart';

abstract interface class SessionRepository {
  Future<List<Session>> fetch();
}
