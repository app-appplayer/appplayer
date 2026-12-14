/// Builds `example/demo_showcase.mbd/` from `apps/demo_ui/test/fixtures/*.json`.
///
/// Philosophy: a bundle is a filesystem snapshot of the server's
/// resource URI responses. Shape translation happens nowhere — the
/// runtime sees identical bytes whether they arrive over an MCP
/// server resource read or through a local `.mbd/ui/**.json` file.
///
/// Layout:
///   demo_showcase.mbd/
///   ├── manifest.json              # manifest only (no ui section)
///   └── ui/
///       ├── app.json             # = ui://app
///       └── pages/
///           ├── layout.json      # = ui://pages/layout
///           ├── display.json     # = ui://pages/display
///           └── ...
///
/// Usage (from repo root):
///   dart run os/appplayer/appplayer/dart/example/tool/build_demo_showcase_bundle.dart
library;

import 'dart:convert';
import 'dart:io';

const _fixturesDir = 'apps/demo_ui/test/fixtures';
const _outputMbd =
    'os/appplayer/appplayer/dart/example/demo_showcase.mbd';
const _iconSource =
    'os/appplayer/appplayer/dart/example/demo_showcase/assets/icon.png';

Future<void> main() async {
  final fixtures = Directory(_fixturesDir);
  if (!fixtures.existsSync()) {
    stderr.writeln('Fixtures directory not found: $_fixturesDir');
    exitCode = 66;
    return;
  }
  final appJsonFile = File('$_fixturesDir/app.json');
  if (!appJsonFile.existsSync()) {
    stderr.writeln('Missing $_fixturesDir/app.json');
    exitCode = 66;
    return;
  }

  // Fresh output directory — easier than computing deltas against any
  // prior build.
  final mbdDir = Directory(_outputMbd);
  if (mbdDir.existsSync()) await mbdDir.delete(recursive: true);
  await mbdDir.create(recursive: true);

  // ui/ tree is a 1:1 mirror of the server's resource URI space.
  final uiDir = Directory('${mbdDir.path}/ui');
  final pagesDir = Directory('${uiDir.path}/pages');
  await pagesDir.create(recursive: true);

  await appJsonFile.copy('${uiDir.path}/app.json');

  final pageFiles = fixtures
      .listSync()
      .whereType<File>()
      .where((f) =>
          f.path.endsWith('.json') && !f.path.endsWith('app.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  for (final f in pageFiles) {
    final name = f.path.split(Platform.pathSeparator).last;
    await f.copy('${pagesDir.path}/$name');
  }

  // Manifest is the only typed section the bundle schema requires.
  // The `ui` section is intentionally absent — every page lives as a
  // standalone JSON file under ui/.
  final appJson =
      jsonDecode(await appJsonFile.readAsString()) as Map<String, dynamic>;

  // ui/app/info.json mirrors the manifest fields the launcher reads via
  // `ui://app/info`. Without this file the bundle-backed server has no
  // way to expose metadata, and bundle-installed apps appear in the
  // launcher with an empty name.
  final appInfoDir = Directory('${uiDir.path}/app');
  await appInfoDir.create(recursive: true);
  final appInfo = <String, dynamic>{
    'id': 'com.makemind.examples.demo_showcase',
    'name': 'UI Showcase',
    'version': (appJson['version'] as String?) ?? '1.0.0',
    // Read by people browsing a launcher or a store, so it says what the app
    // shows rather than how it was made.
    'description': 'A tour of the pieces an app screen is built from: text, '
        'buttons, lists, input fields and more. Open it and tap around to see '
        'each one.',
    'category': 'developer',
    'publisher': <String, dynamic>{
      'name': 'MakeMind Examples',
      'email': 'examples@makemind.dev',
    },
  };
  await File('${appInfoDir.path}/info.json').writeAsString(
    const JsonEncoder.withIndent('  ').convert(appInfo),
    flush: true,
  );

  // The icon is a file the bundle carries, so it shows without a network
  // and belongs to the app rather than to a third party.
  final assetsDir = Directory('${mbdDir.path}/assets');
  await assetsDir.create(recursive: true);
  await File(_iconSource).copy('${assetsDir.path}/icon.png');

  final manifest = <String, dynamic>{
    'id': appInfo['id'],
    'name': appInfo['name'],
    'version': appInfo['version'],
    'schemaVersion': '1.0.0',
    'type': 'application',
    'entryPoint': 'ui.app',
    'description': appInfo['description'],
    'icon': 'bundle://assets/icon.png',
    // Name and description in each language a launcher shows; the default
    // above is the English text.
    'localization': <String, dynamic>{
      'ko': <String, String>{
        'name': 'UI 쇼케이스',
        'description': '앱 화면을 이루는 요소를 둘러봅니다: 글자, 버튼, 목록, '
            '입력 칸 등. 열어서 눌러 보며 하나씩 확인해 보세요.',
      },
      'ja': <String, String>{
        'name': 'UI ショーケース',
        'description': 'アプリの画面を形づくる部品を一通り見られます: テキスト、'
            'ボタン、リスト、入力欄など。開いてタップしながら一つずつ確かめてください。',
      },
      'zh': <String, String>{
        'name': 'UI 展示',
        'description': '浏览构成应用界面的各个部件：文字、按钮、列表、输入框等。'
            '打开后点一点，逐个看看。',
      },
    },
    'provider': 'MakeMind',
    'license': 'MIT',
    'category': appInfo['category'],
    'tags': <String>['showcase', 'reference'],
    'publisher': appInfo['publisher'],
  };

  final bundle = <String, dynamic>{
    'schemaVersion': '1.0.0',
    'manifest': manifest,
  };
  await File('${mbdDir.path}/manifest.json').writeAsString(
    const JsonEncoder.withIndent('  ').convert(bundle),
    flush: true,
  );

  stdout.writeln(
      'Wrote ${mbdDir.path} (${pageFiles.length} pages)');
}
