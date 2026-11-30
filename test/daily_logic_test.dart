import 'package:flutter_test/flutter_test.dart';
import 'package:raasta/core/data/daily.dart';

void main() {
  group('dayKey / daysToExam', () {
    test('dayKey format yyyy-mm-dd', () {
      expect(dayKey(DateTime(2026, 2, 5)), '2026-02-05');
    });
    test('countdown: aaj 0, kal 1, beet gaya negative', () {
      final now = DateTime(2026, 11, 28, 15, 30);
      expect(daysToExam(DateTime(2026, 11, 28, 9, 0), now), 0);
      expect(daysToExam(DateTime(2026, 11, 29), now), 1);
      expect(daysToExam(DateTime(2027, 2, 15), now), 79);
      expect(daysToExam(DateTime(2026, 11, 20), now), -8);
    });
  });

  group('streak', () {
    final now = DateTime(2026, 11, 28);
    String k(int back) => dayKey(now.subtract(Duration(days: back)));

    test('khaali = 0', () {
      expect(currentStreak({}, now), 0);
    });
    test('aaj + pichhle 2 din = 3', () {
      expect(currentStreak({k(0), k(1), k(2)}, now), 3);
    });
    test('aaj nahi, kal tak = streak zinda (kal ki gin-ti)', () {
      expect(currentStreak({k(1), k(2), k(3)}, now), 3);
    });
    test('beech me gap = tooti hui gin-ti', () {
      expect(currentStreak({k(0), k(2), k(3)}, now), 1);
      expect(currentStreak({k(2), k(3)}, now), 0);
    });
  });

  group('tasks / routine JSON', () {
    test('roundtrip', () {
      final tasks = [
        const DailyTask(
            id: 'a', title: 'Maths revision', dateKey: '2026-11-28'),
        const DailyTask(
            id: 'b', title: 'Notes', dateKey: '2026-11-29', done: true),
      ];
      final back = decodeTasks(encodeTasks(tasks));
      expect(back.length, 2);
      expect(back[0].title, 'Maths revision');
      expect(back[1].done, isTrue);
    });
    test('routine samay ke kram me sort hoti hai', () {
      final raw = encodeRoutine(const [
        RoutineItem(id: '1', time: '19:00', title: 'Shaam'),
        RoutineItem(id: '2', time: '06:30', title: 'Subah'),
      ]);
      final back = decodeRoutine(raw);
      expect(back.first.time, '06:30');
    });
    test('kharab JSON par khaali soochi, crash nahi', () {
      expect(decodeTasks('not json'), isEmpty);
      expect(decodeRoutine(null), isEmpty);
    });
  });

  group('Field of the Week', () {
    test('har hafte badalta hai, soochi ke andar rehta hai', () {
      final ids = ['a', 'b', 'c', 'd', 'e'];
      final w1 = fieldOfTheWeek(ids, DateTime(2026, 11, 23));
      final w2 = fieldOfTheWeek(ids, DateTime(2026, 11, 30));
      expect(ids.contains(w1), isTrue);
      expect(w1, isNot(w2));
      expect(fieldOfTheWeek(const [], DateTime(2026, 1, 1)), isNull);
    });
  });

  group('exam sujhav', () {
    test('board stage par agla Feb 15', () {
      final d = suggestedExamDate('stage.11_12', DateTime(2026, 11, 28));
      expect(d, DateTime(2027, 2, 15));
      final d2 = suggestedExamDate('stage.9_10', DateTime(2026, 1, 10));
      expect(d2, DateTime(2026, 2, 15));
    });
    test('doosre stage par sujhav nahi', () {
      expect(suggestedExamDate('stage.grad', DateTime(2026, 11, 28)), isNull);
      expect(suggestedExamDate(null, DateTime(2026, 11, 28)), isNull);
    });
  });

  group('notification samagri — vyaktigat + emoji bhav', () {
    test('subah: kadam + goal line me, streak par emoji badalta hai', () {
      final t = morningText(
          en: false,
          goalName: 'Doctor (MBBS)',
          nextStep: 'NEET ki taiyaari',
          streak: 0);
      expect(t.body, contains('NEET ki taiyaari'));
      expect(t.body, contains('Doctor (MBBS)'));
      final t7 = morningText(en: false, nextStep: 'X', streak: 7);
      expect(t7.title, startsWith('🎉'));
      final t3 = morningText(en: false, nextStep: 'X', streak: 3);
      expect(t3.title, startsWith('😊'));
    });
    test('milestone emoji: 30 shaant, 1 aag', () {
      expect(milestoneText(en: false, daysLeft: 30).title, startsWith('😊'));
      expect(milestoneText(en: false, daysLeft: 15).title, startsWith('👍'));
      expect(milestoneText(en: false, daysLeft: 7).title, startsWith('😟'));
      expect(milestoneText(en: false, daysLeft: 1).title, startsWith('🔥'));
      expect(milestoneText(en: false, daysLeft: 30, examName: 'Board').title,
          contains('30'));
    });
    test('wapas-bulana: 2 din halka naraz, 4 din gussa, 8 din sakht', () {
      expect(comebackText(en: false, daysAway: 2).title, startsWith('🙁'));
      expect(comebackText(en: false, daysAway: 4).title, startsWith('😠'));
      expect(comebackText(en: false, daysAway: 4).body, contains('streak'));
      expect(comebackText(en: false, daysAway: 8).title, startsWith('😡'));
    });
    test('hafte ka field: naam sandesh me', () {
      final t = weeklyFieldText(en: false, fieldName: 'Patwari');
      expect(t.title, contains('Patwari'));
      expect(t.title, startsWith('🌟'));
    });
    test('shaam: bacha hua kaam dikhta hai', () {
      final t = eveningText(en: false, pendingThing: 'Maths revision');
      expect(t.body, contains('Maths revision'));
    });
  });
}
