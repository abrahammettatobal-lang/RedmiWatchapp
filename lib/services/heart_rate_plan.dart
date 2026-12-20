// SPDX-License-Identifier: AGPL-3.0-or-later

/// Picks how often the watch measures the heart rate: every [restMin]
/// minutes at rest and every [activeMin] while moving. The watch keeps a
/// single interval, so the app changes it when the steps say you started or
/// stopped moving. During a workout the watch measures continuously anyway.
class HeartRatePlan {
  static const restMin = 10;
  static const activeMin = 1;

  /// Steps per minute from which you count as moving, and below which
  /// (twice in a row) you count as resting again.
  static const moving = 50;
  static const resting = 20;

  /// Readings closer than this to the last one are not compared yet.
  static const window = Duration(minutes: 2);

  bool active = false;
  int? _steps;
  DateTime? _at;
  int _calm = 0;

  /// Starts over at rest (after a connection).
  void reset() {
    active = false;
    _steps = null;
    _at = null;
    _calm = 0;
  }

  /// Takes today's step total at [at]. Returns the new interval in minutes
  /// when it should change, or null.
  int? update(int steps, DateTime at) {
    final ps = _steps, pa = _at;
    if (ps == null || pa == null || steps < ps || at.day != pa.day || at.isBefore(pa)) {
      _steps = steps;
      _at = at;
      return null;
    }
    final elapsed = at.difference(pa);
    if (elapsed < window) return null;
    _steps = steps;
    _at = at;
    final perMin = (steps - ps) / (elapsed.inSeconds / 60);
    if (!active) {
      if (perMin >= moving) {
        active = true;
        _calm = 0;
        return activeMin;
      }
      return null;
    }
    if (perMin < resting) {
      _calm++;
      if (_calm >= 2) {
        active = false;
        _calm = 0;
        return restMin;
      }
    } else {
      _calm = 0;
    }
    return null;
  }
}
