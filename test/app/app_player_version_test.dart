import 'dart:io';

import 'package:appplayer/app/app_player_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('appPlayerVersion equals the pubspec version', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final match = RegExp(
      r'^version:\s*(\S+)\s*$',
      multiLine: true,
    ).firstMatch(pubspec);
    expect(match, isNotNull);
    expect(appPlayerVersion, match!.group(1));
  });
}
