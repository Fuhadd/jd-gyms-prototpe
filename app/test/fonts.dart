import 'dart:io';

import 'package:flutter/services.dart';

/// Loads Manrope and the Material icons so goldens show real text, not boxes.
Future<void> loadAppFonts() async {
  final manrope = FontLoader('Manrope');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    manrope.addFont(rootBundle.load('assets/fonts/Manrope-$w.ttf'));
  }
  await manrope.load();
  // Codes use the system's Menlo, which tests cannot load: stand in with Manrope Bold.
  await (FontLoader(
    'Menlo',
  )..addFont(rootBundle.load('assets/fonts/Manrope-ExtraBold.ttf'))).load();
  final root =
      Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;
  final icons = File(
    '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (icons.existsSync()) {
    final bytes = icons.readAsBytesSync();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
  }
}
