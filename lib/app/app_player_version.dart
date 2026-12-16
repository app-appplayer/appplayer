/// The AppPlayer version this code is, as `name+build` (e.g. `0.1.9+18`).
///
/// It is the AppPlayer (Standard) release line. The bundle installer receives it through
/// `AppPlayerCoreService.initialize` (`appPlayerVersion`) and checks a
/// bundle's `compatibility` range against the version name only; the
/// `+build` part is ignored. Kept equal to `pubspec.yaml` `version` — a
/// test enforces it.
const String appPlayerVersion = '0.1.9+18';
