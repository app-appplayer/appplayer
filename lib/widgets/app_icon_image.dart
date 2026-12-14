import 'dart:io' show File;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Draws an app icon from the URI its metadata announced: a file the
/// installed bundle carries (`file:`), one it carries inline (`data:`), or
/// a web address. Anything that cannot be drawn shows [fallback].
Widget appIconImage(
  String uri, {
  required Widget fallback,
  BoxFit fit = BoxFit.cover,
  double? width,
  double? height,
}) {
  final parsed = Uri.tryParse(uri);
  final inline = parsed?.data;
  if (inline != null) {
    return Image.memory(
      inline.contentAsBytes(),
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
  if (parsed != null && parsed.scheme == 'file') {
    if (kIsWeb) return fallback;
    return Image.file(
      File(parsed.toFilePath()),
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
  return Image.network(
    uri,
    fit: fit,
    width: width,
    height: height,
    errorBuilder: (_, __, ___) => fallback,
    loadingBuilder: (context, child, progress) =>
        progress == null ? child : fallback,
  );
}

/// [field] (`name` or `description`) of an app's metadata in [language]:
/// the app's own translation when it declared one for that language, else
/// its default text.
String? localizedMetadataText(
  Map<String, dynamic> meta,
  String field,
  String language,
) {
  final localization = meta['localization'];
  if (localization is Map) {
    final keys = <Object?>[
      language,
      ...localization.keys.where(
        (k) => '$k'.split(RegExp('[-_]')).first == language,
      ),
    ];
    for (final key in keys) {
      final entry = localization[key];
      if (entry is Map && entry[field] is String) {
        return entry[field] as String;
      }
    }
  }
  final base = meta[field];
  return base is String ? base : null;
}
