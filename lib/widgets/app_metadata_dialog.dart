import 'package:appplayer_core/appplayer_core.dart';
import 'package:appplayer_workspace/app_info_io.dart';
import 'package:appplayer_workspace/appplayer_workspace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app/design_tokens.dart';
import '../l10n/app_strings.dart';
import '../models/app_config.dart';
import 'app_icon_image.dart';

/// Shows metadata for a launcher entry — description, version,
/// publisher, category, screenshots — rendered from the cached
/// [AppConfig.metadataJson] snapshot. Returns a silent empty-state card
/// when no metadata has been fetched yet (e.g. first registration
/// failed and the user hasn't launched the app).
class AppMetadataDialog extends StatefulWidget {
  const AppMetadataDialog({super.key, required this.app});

  final AppConfig app;

  static Future<void> show(BuildContext context, AppConfig app) {
    return showDialog<void>(
      context: context,
      builder: (_) => AppMetadataDialog(app: app),
    );
  }

  @override
  State<AppMetadataDialog> createState() => _AppMetadataDialogState();
}

class _AppMetadataDialogState extends State<AppMetadataDialog> {
  AppConfig get app => widget.app;

  /// What the bundle this device holds says about itself (app info 1F).
  AppInfoFacts? _facts;

  @override
  void initState() {
    super.initState();
    _loadFacts();
  }

  Future<void> _loadFacts() async {
    final bundleId = app.bundleId;
    if (bundleId == null) return;
    try {
      final core = context.read<AppPlayerCoreService>();
      final facts = await readInstalledAppFacts(
        [
          for (final b in await core.listInstalledBundles())
            (
              key: b.id,
              version: b.version,
              installedAt: b.installedAt,
              installPath: b.installPath
            ),
        ],
        language: S.language,
      );
      final key = installKeyOf(facts.keys, bundleId);
      if (mounted && key != null) setState(() => _facts = facts[key]);
    } on Object {
      // The card's own values still show.
    }
  }

  @override
  Widget build(BuildContext context) {
    final meta = app.metadataJson;
    final facts = _facts;
    final theme = Theme.of(context);
    final words = AppInfoWords.of(S.language);
    final publisher = facts?.publisher ??
        (meta?['publisher'] is String ? meta!['publisher'] as String : null);
    final headline = appInfoHeadline(
      AppInfoFacts(
        version: app.bundleVersion ??
            facts?.version ??
            (meta?['version'] is String ? meta!['version'] as String : null),
        installedAt: facts?.installedAt,
        sizeBytes: facts?.sizeBytes,
        minAppPlayer: facts?.minAppPlayer,
      ),
      words: words,
    );
    return AlertDialog(
      title: Text(app.name),
      content: SizedBox(
        width: 400,
        child: meta == null && facts == null
            ? Text(S.get('meta.dialog.not_received'),
                style: theme.textTheme.bodyMedium)
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (app.iconUrl != null && app.iconUrl!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.base),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: appIconImage(
                            app.iconUrl!,
                            height: 64,
                            width: 64,
                            fallback: const SizedBox(),
                          ),
                        ),
                      ),
                    if (publisher != null)
                      Text(publisher, style: theme.textTheme.bodyMedium),
                    if (headline != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.base),
                        child: Text(
                          headline,
                          key: const Key('meta.headline'),
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    if (meta != null &&
                        localizedMetadataText(
                                meta, 'description', S.language) !=
                            null)
                      _row(
                          S.get('meta.description'),
                          localizedMetadataText(
                              meta, 'description', S.language)!,
                          theme),
                    if (meta?['category'] is String)
                      _row(S.get('meta.category'), meta!['category'] as String,
                          theme),
                    if (meta?['homepage'] is String)
                      _row(S.get('meta.homepage'), meta!['homepage'] as String,
                          theme),
                    if (meta?['privacyPolicy'] is String)
                      _row(S.get('meta.privacy'),
                          meta!['privacyPolicy'] as String, theme),
                    if (facts != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(S.get('meta.access'),
                          style: theme.textTheme.labelMedium),
                      const SizedBox(height: AppSpacing.sm),
                      if (facts.rights.isEmpty)
                        Text(S.get('meta.access.none'),
                            style: theme.textTheme.bodyMedium)
                      else
                        for (final r in facts.rights)
                          _row(r.label, r.description ?? '', theme),
                    ],
                    if (meta?['appId'] is String)
                      _row('ID', meta!['appId'] as String, theme),
                  ],
                ),
              ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(S.get('common.close')),
        ),
      ],
    );
  }

  Widget _row(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 84,
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
