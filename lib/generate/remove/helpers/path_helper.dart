import 'package:morpheme_cli_lite/dependency_manager.dart';

/// Helper class for path construction in remove commands.
abstract class PathHelper {
  /// Gets the path for a feature directory.
  static String getFeaturePath(String featureName) {
    return join(current, 'features', featureName);
  }

  /// Gets the path for a feature test directory.
  static String getFeatureTestPath(String featureName) {
    return join(current, 'features', featureName, 'test');
  }
}
