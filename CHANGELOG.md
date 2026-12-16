## 0.1.9 (18) — Apps follow the AppPlayer language

- **Language:** apps open in the language chosen in the AppPlayer settings;
  they followed only the phone language (`appplayer_core` `^0.7.9`). An app
  that sets its own language keeps it.

## Unreleased

- App info opens with who made the app and version · installed date · size · lowest AppPlayer, and lists the access rights the bundle asks for. Reading and wording are the shared ones in `appplayer_workspace` (app info standard 1F).

## 0.1.9 (17) — Market apps open again, number and PIN fields fixed

- **Market apps open again:** an app from Market that states a minimum
  AppPlayer version opens; it was refused when opened (`appplayer_core`
  `^0.7.8`).
- **Number fields:** a minus sign can be typed, and the value shows the
  decimal places the app sets (`flutter_mcp_ui_runtime` `^0.9.8`).
- **PIN fields:** the boxes clear when the app clears the value, and a full
  PIN is no longer submitted again on every key.
- **Fonts:** fonts an app bundles are applied.

## 0.1.9 (16) — App theme, live device screens, charts and app icons

- **Bundle device screens keep updating after returning to the app:** a
  bundle that shows a device's values keeps updating after leaving the app
  and coming back (`appplayer_core` `^0.7.7`).
- **App theme:** an app that sets its own theme keeps it. `light` or
  `dark`, declared or bound to the app's own setting, wins over the
  AppPlayer setting; `system`, the default, follows the AppPlayer setting.
- **Dashboard device tiles keep updating:** a board tile no longer stops
  receiving values after it is rebuilt, and a failed redraw no longer leaves
  it on an error.
- **Screen size:** an app's or page's fixed form factor and its own width
  breakpoints are honoured (`flutter_mcp_ui_runtime` `^0.9.5`,
  `appplayer_core` `^0.7.6`).
- **Charts and gauges:** apps can use the new measurement charts (`trend`,
  `linearGauge`, `xyPlot`, `spectrum`) and chart padding, frame, axis label
  and step options; a small `graph` now draws and x labels no longer overlap
  (`flutter_mcp_ui_runtime` `^0.9.4`).
- **App icons and descriptions:** an icon a bundle carries inside itself
  now shows on its tile, dashboard card and info; it used to fall back to
  the default icon. A bundle's own description in the app language shows in
  the info dialog (`appplayer_core` `^0.7.5`). The UI Showcase example
  carries its own icon and its name and description in Korean, Japanese and
  Chinese.
- **Server apps:** an app opened right after it was added keeps its
  connection; the first open of a newly added command-line app used to fail
  until Retry (`appplayer_core` `^0.7.3`).
- **System notifications:** on phones, a notification an app sends to the
  system (`client.notification`) now appears in the system's notifications
  under that app's name; it used to be refused as unsupported. When
  notification permission is off, the app is told so. In-app messages
  (`notification`, `snackBar`) are unchanged and still show inside the app
  (`appplayer_core` `^0.7.4`).
- **App actions:** values an app fills into a notification, a saved value or
  a copy are filled in before they run; they used to arrive as the literal
  `{{name}}` (`flutter_mcp_ui_runtime` `^0.9.3`).

## 0.1.8 (15) — Android opens again

- **Android:** the app opens again. The store build of 0.1.8 (14) stopped at
  start: release shrinking removed the database class the background-work
  library looks up by name, so it could not start.
- **Server apps on the desktop:** a server app added with a command name such
  as `dart` now starts when AppPlayer is opened from the Dock or Finder; the
  name is looked up in your terminal's PATH (`appplayer_core` `^0.7.2`).
- **README:** release build commands carry `--no-tree-shake-icons`.

## 0.1.8 (14) — 2026-12-02 — Flutter 3.50.1 and the latest packages

- **Flutter 3.50.1** (Dart 3.14). The macOS universal release build works
  again on Xcode 27.
- **Dependencies:** `appplayer_core` `^0.6.0` (a server app opens from
  `ui://app` only), `brain_kernel` `^0.4.2`, `pdfrx` `^2.4.8`, `mcp_bundle`
  `^0.4.16` (a whole number in an expression stays a whole number: `42 + 1`
  shows `43`, not `43.0`), `mcp_client` `^3.0.2`, `mcp_io` `^0.2.3` and the
  io drivers at their latest releases.

## 0.1.7 — 2026-11-11 — the store builds, and the published package set

Everything the store builds of 0.1.6 (builds 1–12) carried, and the dependency
floors moved since.

- **Connection failure screen.** It shows one plain line (what failed and
  to check the server address) with side margins; the raw error text sits in a
  folded *Details* section. A server saved with STDIO that cannot open on a
  phone or tablet says so and points to Edit.
- **Tile names stay whole.** A name with no space, such as `127.0.0.1`, shrinks
  to fit one line instead of wrapping inside the number.
- **Trust level text** in Korean, Japanese and Chinese no longer mixes in the
  English words *client* and *override*.
- **No STDIO on phones and tablets.** Adding a server on iOS or Android offers
  only SSE and Streamable HTTP, and a new server starts as Streamable HTTP; a
  phone cannot start a program as a child process. macOS, Windows and Linux are
  unchanged. A server already saved with STDIO still opens for editing and
  keeps its value.
- **Fewer Android permissions.** The foreground-service permissions, the
  keep-alive service and the exact-alarm permission are no longer declared.
  A scheduled notification is delivered at an inexact time.
- **App icon** on iOS and Android (adaptive icon on Android 8 and later); the
  Android app name is `AppPlayer`. Build number `10` (`0.1.6+10`).
- **The scan button is a plain QR reader.** It shows what the code holds and
  offers what fits: *Install* for a `.mcpb` link and *Add as server* for any
  other web link, each opening the add-app form with the address filled in,
  and *Open link* to hand it to the system. No host is checked and nothing is
  connected or opened until you choose. Before, a code had to be on
  `demo.appplayer.app`, which was never served, so no scan opened anything.
- **iOS usage descriptions** for Bluetooth, the local network, location and
  photos; each is used only when a connection or an opened app asks for it.
- **Quitting ends the servers it started.** A local (stdio) server is the
  player's child process; quitting from the menu or being told to end
  (`SIGTERM`) now closes it first. Left open it outlived the player and kept
  running — on macOS, the "running in the background" notice.
- **A name you give an app stays.** The name an app announces replaces only a
  name filled in automatically (a transport hint, an id). The same server
  registered twice with different settings stays two tiles you can tell apart.
- **Application id is `app.appplayer`** on Android, iOS, macOS and Linux — the
  reverse of the product's own domain `appplayer.app`. It was
  `com.makemind.appplayer` / `com.makemind.appPlayer`.
- **Dependency floors moved to what was published**: `appplayer_core ^0.5.0`,
  `brain_kernel ^0.4.0`, `mcp_bundle ^0.4.14`, `flutter_mcp_ui_core ^0.6.13`,
  `flutter_mcp_ui_runtime ^0.8.9`, `mcp_server ^3.1.1`.

## 0.1.6 — 2026-08-27 — a code is resolved by the registry it came from

**The resolver address follows the link's host.** `buildEntryController` took a
single resolver endpoint beside a **set** of claimed hosts, and that asymmetry
is the shape that sends one issuer's code to another issuer's registry — the
day a second host is claimed it goes quietly to the first, and a wrong answer
there decides what the viewer is shown.

Platform spec 19 §2 puts the resolver on the entry host domain, so the host a
code arrived on *is* which registry answers. The address is now derived per
call — `https://<host>/api/e/<code>` — and `buildEntryController(resolverPath:)`
replaces `resolverEndpoint:`. One path for every issuer, because a host reads
all its claimed domains with one controller.

Nothing changes for this build's own demo host: a `demo.appplayer.app` link
still resolves against `https://demo.appplayer.app/api/e`.

Floors: `appplayer_core ^0.1.25 → ^0.1.27` — the port signature carrying the
host lives there — and `flutter_mcp_ui_runtime ^0.7.4 → ^0.7.7`,
`flutter_mcp_ui_core ^0.6.3 → ^0.6.5`, raised to the versions released
alongside this build rather than the ones the floors happened to name.

**The demo bundle builder wrote a name the rest of the tree disagreed with.**
`example/tool/build_demo_showcase_bundle.dart` emitted `위젯 갤러리` into
`ui/app/info.json` — the name the launcher reads — while the shipped bundle,
its manifest and the demo server all say `UI Showcase`. Running the tool
reverted the name and failed the integration tests that pin it. The tool now
writes `UI Showcase`.

## 0.1.5 — 2026-08-08 — the platform powers behind the declared behaviours

Recorded after the fact: 0.1.5 was cut and pushed on 2026-08-08 and this entry
was not written at the time. The content below is read from the commits, not
reconstructed from intent.

**Host media capabilities** (UI DSL §6.13). Sound, media playback, a web
engine, PDF and vector animation arrive as host-supplied implementations
(`lib/adapters/host_media/`). The runtime owns the widget, the transport UI,
the asset reference and the error routing; what it cannot do is decode audio or
run a browser, so those are handed in — the shape asset resolution already
used. A tier that wires fewer of them still renders documents, and every widget
it cannot serve reports the absence rather than drawing a facsimile.

New dependencies for those powers: `just_audio`, `video_player`,
`webview_flutter`, `lottie`, `pdfrx`. Registered on Windows as well as the
other boards.

The recipe is vendored, and `test/adapters/vendored_host_media_in_sync_test.dart`
holds the copy to its source — a vendored file that drifts is a fix applied in
one place and absent in the other.

**Dependency floors moved to what was published**: `appplayer_core ^0.1.20 →
^0.1.25`, `flutter_mcp_ui_core ^0.6.0 → ^0.6.3`, `flutter_mcp_ui_runtime
^0.7.0 → ^0.7.4`, plus `connectivity_plus`.

## 0.1.4 — 2026-07-29 — entry links (platform spec 19)

Standard becomes the **concept entry host**: a scanned or tapped link on the demo domain opens a served app on the page the medium asked for.

- Claims `demo.appplayer.app/e/*` as an Android App Link. Production media belong to the shipped product — an open-source concept build intercepting them would take over scans it cannot fully serve, and a domain is claimable by exactly one application (§3.4).
- Supported targets are `server`, `localServer` and `external`. That is not a reduced set: it is exactly the guest path the standard defines, since a guest cannot pass an account wall and therefore never needs an account-gated target. A `bundle` or `listing` entry surfaces as unsupported instead of being quietly redirected — this build ships no marketplace, and pretending otherwise is how a stale binding hides.
- `EntryLinkService` subscribes once and feeds every link through the same call, so an intercepted link, a scanner and a deferred entry are one code path (§9.2). A link on a host we do not claim is logged and dropped rather than shown to the viewer; a stream error does not cost every later scan; a failure never crashes the app it opened.
- **Built-in scanner** (`/entry/scan`, camera + `qrCode`). It is one acquisition source among three, so it produces a URL and hands it to the same call an intercepted link takes — nothing downstream knows which door the code came through. Detection is de-duplicated and guarded while a resolution is in flight, because a camera fires the same code many times a second and the first resolve would otherwise still be running when the twentieth started. Scanning a code we do not claim says so out loud: the person aimed at it deliberately, unlike a link that merely arrived.
- `routeEntryOutcome` is the **single** outcome switch. A scan and a link are the same entry (§9.2); two copies of that switch is how the two paths drift apart, and the copy that gets forgotten is the one that breaks.
- The scan affordance sits in the home chrome rather than behind a setting — a code in front of someone is a now-or-never affordance.
- **Deferred entry resumes after an install** (§3.5). Android reads the Play install referrer (`entry_code=<code>`, percent-decoded so a partitioned code space survives); other platforms have no mechanism, so the home chrome offers a way back instead of landing silently. Resolution happens **after** the install, never from an answer minted before it — custody may have changed while the store was busy. A code that survived but no longer resolves falls back to the same offer rather than a home screen that looks like the scan never happened.
- The recovery offer reaches the home screen as an explicit optional listenable rather than an ambient provider: a required one would make the chrome unmountable in tests and in any host that runs no entry links, and a bare `Provider<bool>` collides with the next boolean anyone provides.
- This build declares `canIdentify: false` — it ships no sign-in, so an entry demanding an identified viewer is refused with that reason rather than opened as a guest.
- The issuer stays **visible while their surface is shown**, not named once and dismissed: a scanned code has no address bar, so without it the viewer cannot tell whose surface they are looking at. A resolver `notice` renders alongside it.
- Trust gate (`EntryGateScreen`) names the issuer **before** anything else and says what stopped the entry, never suggesting another destination.
- When the app no longer has the page the entry named, the opened screen says so instead of silently showing its start page (§9.6).

- **Application id aligned with the tier convention** — `com.example.appplayer` (the Flutter template default) became `com.makemind.appplayer`, matching `_pro` / `_x` / `_custom`. A `com.example.*` id cannot be published and cannot back an app-link claim, so this was a prerequisite rather than a cleanup. Android namespace + Kotlin package, iOS/macOS bundle identifiers, Linux and Windows ids all moved with it.
- **iOS associated-domains entitlement** — `Runner.entitlements` declaring `applinks:demo.appplayer.app`, wired through `CODE_SIGN_ENTITLEMENTS` on all three Runner configurations (the pattern this project's macOS target already uses). Not verified by an iOS build in this workspace; the project file and both plists lint clean.

**Not done in-tree:** the domain half of the claim — `/.well-known/assetlinks.json` and `apple-app-site-association` on `demo.appplayer.app`, which does not exist yet (requested from the site owner). Until they are served, a tapped link opens a browser instead of the app on both platforms — a silent downgrade, not an error. The built-in scanner reaches the same code path meanwhile.



## 0.1.3 — 2026-07-20

### Added

- **BLE board connection** — connect to a nearby ESP32 (or other) MCP-over-BLE
  board directly from the app. Vendors the `ble_transport` recipe (layer ② of
  the extension-transport standard) onto `appplayer_core`'s layer-①
  `connectExtensionTransport` seam via `ble_extension.dart`.
- **Debug MCP host** — desktop-only, settings-gated debug MCP endpoint
  (`ui.screenshot` / `tree` / `tap` / `type`) on port 7931 (Standard) so it
  stays clear of Pro's 7930 when both run on one machine.

### Changed

- **Dependency floors raised to published artifacts** — `appplayer_core`
  `^0.1.9 → ^0.1.13`, plus direct `brain_kernel ^0.1.8` and `mcp_client ^2.1.0`
  (the BLE entry API needs `brain_kernel` directly). Resolves entirely from
  pub.dev — no path overrides.

## 0.1.2 — 2026-06-26

### Added

- **Theme-inherit window chrome** — the native macOS window title bar (and the mobile status / navigation bars on iOS · Android) now follow the launcher's effective brightness (`light` / `dark` / `system`) via an `appplayer/window` method channel plus `SystemChrome` overlay, instead of a fixed system appearance. Removes the mismatched white title bar over dark content.
- **io device capability** — policy-gated `io.*` surface with a process driver (desktop OS execution, deny-by-default · plan→commit) plus network drivers (`modbus` · `mqtt` · `http` · `scpi`), wired via the vendored `io_drivers` recipe copy.

### Changed

- App display name is now **AppPlayer** (`PRODUCT_NAME`), replacing the lowercase `appplayer` that showed in the title bar / Dock / menu bar.
- App icon set to the white AppPlayer logo (macOS AppIcon set).

### Inherited via appplayer_core

- **brain_kernel KernelApp wiring** — `AppPlayerCoreService.initialize` boots `KernelApp`, registers `standardTools(app)` (41 in-process tools), and wires the `BundleSessionBridge` lifecycle. The Standard shell adds no wiring code — it inherits this automatically by calling Core.
- **8 facade tool surfaces** — `bk.fact.*` · `bk.skill.*` · `bk.profile.*` · `bk.philosophy.*` · `bk.workflow.*` · `bk.pipeline.*` · `bk.runbook.*` · `bk.agent.*` · `bk.knowledge.*` (41 wrappers) available automatically.
- **`kb://<facade>/<id>` URI scheme** — served by `BundleSessionBridge`.
- **MCP serving** — via appplayer_core: the active bundle is exposed at `bundle://manifest.json`, and a server-served bundle is reconstructed and run identically to a local one.

### Dependencies

- `appplayer_core` `^0.1.6` → `^0.1.9`
- `mcp_bundle` `^0.4.5` · `mcp_io` `^0.2.2` · `mcp_io_process` `^0.1.1` (io device capability + internal-dep latest).

## 0.1.1

- Bumped `appplayer_core` to `^0.1.6` (mcp_ui 1.3.4 cycle: `flutter_mcp_ui_core` 0.4.0 / `flutter_mcp_ui_runtime` 0.5.0 + `mcp_bundle` 0.3.1 cascade).

## 0.1.0

- Initial open-source reference release of AppPlayer Standard.
- Composition root + adapter wiring for `appplayer_core` (secure storage, HTTP bundle fetcher, shared-prefs server store, logger, metadata sink).
- Standard tier screens — home, app renderer, dashboard, settings, onboarding, app form.
- i18n string table with English default plus Korean / Japanese / Chinese translations.
