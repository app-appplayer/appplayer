import 'package:flutter/foundation.dart';

/// Whether the Debug MCP endpoint (screen capture + input injection on
/// `127.0.0.1`) may be offered on this platform as a person's setting.
///
/// Desktop only (SRS FR-SET-007). On a phone, any other app on the same
/// device can reach a loopback port, and the endpoint has no credential —
/// so a release build on iOS or Android never opens it, whatever is stored.
bool debugMcpSettingOffered({
  bool isWeb = kIsWeb,
  TargetPlatform? platform,
}) {
  if (isWeb) return false;
  switch (platform ?? defaultTargetPlatform) {
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
    case TargetPlatform.linux:
      return true;
    case TargetPlatform.android:
    case TargetPlatform.iOS:
    case TargetPlatform.fuchsia:
      return false;
  }
}

/// Whether the Debug MCP endpoint opens at launch: always in a debug build,
/// otherwise only where the setting is offered and the person turned it on.
bool debugMcpOpens({
  required bool settingOn,
  bool debugBuild = kDebugMode,
  bool isWeb = kIsWeb,
  TargetPlatform? platform,
}) {
  if (isWeb) return false;
  if (debugBuild) return true;
  return settingOn && debugMcpSettingOffered(isWeb: isWeb, platform: platform);
}
