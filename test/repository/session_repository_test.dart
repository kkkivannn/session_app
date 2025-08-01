import 'package:amout_app/models/session.dart';
import 'package:amout_app/repository/session_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'session_repository_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SessionRepository>()])
void main() {
  late MockSessionRepository mockSessionRepository;

  setUp(() {
    mockSessionRepository = MockSessionRepository();
  });

  group("Тесты репозитория SessionRepository", () {
    test("Метод fetch() возвращает ошибку", () async {
      when(mockSessionRepository.fetch()).thenAnswer((_) => Future.error(Exception('DB Error')));
      await expectLater(mockSessionRepository.fetch(), throwsA(isA<Exception>()));
    });

    test('Метод fetch() возвращает корректный список List<Session>', () async {
      final testSessions = [Session.test()];
      when(mockSessionRepository.fetch()).thenAnswer((_) async => testSessions);
      final result = await mockSessionRepository.fetch();
      expect(result, isA<List<Session>>());
      expect(result.length, testSessions.length);
      expect(result.length, 1);
    });

    test('Проверка вызова метода fetch()', () async {
      when(mockSessionRepository.fetch()).thenAnswer((_) async => []);
      await mockSessionRepository.fetch();
      verify(mockSessionRepository.fetch()).called(1);
    });
  });
}
