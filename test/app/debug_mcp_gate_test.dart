import 'package:appplayer/app/debug_mcp_gate.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Debug MCP gate (FR-SET-007)', () {
    test('a release build on a phone never opens, whatever is stored', () {
      for (final p in [TargetPlatform.android, TargetPlatform.iOS]) {
        expect(
          debugMcpOpens(
              settingOn: true, debugBuild: false, isWeb: false, platform: p),
          isFalse,
          reason: '$p',
        );
        expect(debugMcpSettingOffered(isWeb: false, platform: p), isFalse);
      }
    });

    test('a release build on desktop opens only when turned on', () {
      for (final p in [
        TargetPlatform.macOS,
        TargetPlatform.windows,
        TargetPlatform.linux
      ]) {
        expect(debugMcpSettingOffered(isWeb: false, platform: p), isTrue);
        expect(
            debugMcpOpens(
                settingOn: true, debugBuild: false, isWeb: false, platform: p),
            isTrue);
        expect(
            debugMcpOpens(
                settingOn: false, debugBuild: false, isWeb: false, platform: p),
            isFalse);
      }
    });

    test('a debug build opens on every native platform', () {
      for (final p in TargetPlatform.values) {
        expect(
            debugMcpOpens(
                settingOn: false, debugBuild: true, isWeb: false, platform: p),
            isTrue);
      }
    });

    test('web never opens', () {
      expect(debugMcpOpens(settingOn: true, debugBuild: true, isWeb: true),
          isFalse);
      expect(debugMcpSettingOffered(isWeb: true), isFalse);
    });
  });
}
