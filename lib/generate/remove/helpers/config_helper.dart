import 'dart:io';

import 'package:morpheme_cli_lite/dependency_manager.dart';
import 'package:morpheme_cli_lite/helper/recase.dart';

import '../../../helper/helper.dart';

/// Helper class for configuration file operations in remove commands.
abstract class ConfigHelper {
  /// Removes feature references from a locator file.
  static void removeFeatureFromLocator(String featureName) {
    final workingDir = current;
    final pathLibLocator = join(workingDir, 'lib', 'locator.dart');

    if (File(pathLibLocator).existsSync()) {
      String data = File(pathLibLocator).readAsStringSync();

      data = data.replaceAll(
          "import 'package:${featureName.snakeCase}/locator.dart';", '');
      data = data.replaceAll(
          "setupLocatorFeature${featureName.pascalCase}();", '');

      File(pathLibLocator).writeAsStringSync(data);
    }
  }

  /// Removes feature entries from pubspec.yaml.
  static void removeFeatureFromPubspec(String featureName) {
    final workingDir = current;
    final pathPubspec = join(workingDir, 'pubspec.yaml');

    if (File(pathPubspec).existsSync()) {
      String pubspec = File(pathPubspec).readAsStringSync();

      pubspec = pubspec.replaceAll(
        RegExp("\\s+- features/${featureName.snakeCase}"),
        '',
      );
      pubspec = pubspec.replaceAll(
        RegExp(
            "\\s+${featureName.snakeCase}:\\s+path: ./features/${featureName.snakeCase}"),
        '',
      );

      File(pathPubspec).writeAsStringSync(pubspec);
    }
  }
}
