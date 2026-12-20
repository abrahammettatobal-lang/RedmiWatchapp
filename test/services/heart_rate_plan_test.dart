// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:metta_watch/services/heart_rate_plan.dart';

void main() {
  test('every minute once you walk, back to every 10 minutes after resting a while', () {
    final p = HeartRatePlan();
    final t0 = DateTime(2026, 12, 20, 9);
    DateTime at(int min) => t0.add(Duration(minutes: min));
    expect(p.update(1000, at(0)), isNull);
    expect(p.update(1020, at(3)), isNull); // resting
    expect(p.update(1400, at(6)), HeartRatePlan.activeMin); // ~127 steps a minute
    expect(p.update(1750, at(9)), isNull); // still walking
    expect(p.update(1760, at(12)), isNull); // one calm reading is not enough
    expect(p.update(1770, at(15)), HeartRatePlan.restMin);
    expect(p.active, isFalse);
  });

  test('readings close together wait for a longer gap', () {
    final p = HeartRatePlan();
    final t0 = DateTime(2026, 12, 20, 9);
    expect(p.update(0, t0), isNull);
    expect(p.update(200, t0.add(const Duration(seconds: 30))), isNull);
    expect(p.update(400, t0.add(const Duration(minutes: 3))), HeartRatePlan.activeMin);
  });

  test('a new day starts over', () {
    final p = HeartRatePlan();
    expect(p.update(9000, DateTime(2026, 12, 20, 23, 58)), isNull);
    expect(p.update(10, DateTime(2026, 12, 21, 0, 2)), isNull);
  });
}
