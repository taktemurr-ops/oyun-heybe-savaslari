import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_heybe_savaslari/oyun_heybe_savaslari.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(heybeSavaslariConfig.title.length, 33);
    expect(heybeSavaslariConfig.tagline.length, 33);
    for (final s in heybeSavaslariConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(heybeSavaslariConfig.gameId, heybeSavaslariId);
    expect(heybeSavaslariRules.gameId, heybeSavaslariId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(heybeSavaslariRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: heybeSavaslariId, optionalMechanics: heybeSavaslariRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(heybeSavaslariRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
