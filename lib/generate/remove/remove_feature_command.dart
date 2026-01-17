import 'package:morpheme_cli_lite/constants.dart';
import 'package:morpheme_cli_lite/dependency_manager.dart';

import '../../helper/helper.dart';
import 'helpers/path_helper.dart';
import 'helpers/config_helper.dart';

/// Command to remove a feature module from the project.
///
/// This command removes a feature module, with optional app scoping:
/// - Deletes the feature directory
/// - Removes feature references from locator files
/// - Updates pubspec.yaml files
///
/// Usage:
/// ```
/// morpheme_lite remove-feature <feature_name>
class RemoveFeatureCommand extends Command {
  @override
  String get name => 'remove-feature';

  @override
  String get description => 'Remove a feature module from the project.';

  @override
  String get category => Constants.generate;

  @override
  void run() async {
    // Validate inputs
    if (argResults?.rest.isEmpty ?? true) {
      _handleError('Feature name is required');
      return;
    }

    final featureName = (argResults?.rest.first ?? '').snakeCase;

    // Validate feature exists
    final pathFeature = PathHelper.getFeaturePath(featureName);
    if (!exists(pathFeature)) {
      _handleError('Feature "$featureName" does not exist');
      return;
    }

    try {
      // Remove feature directory
      _removeFeatureDirectory(pathFeature);

      // Update locator file
      ConfigHelper.removeFeatureFromLocator(featureName);

      // Update pubspec.yaml
      ConfigHelper.removeFeatureFromPubspec(featureName);

      // Format code
      await _formatCode();

      StatusHelper.success('Successfully removed feature "$featureName"');
    } catch (e) {
      _handleError('Failed to remove feature "$featureName": ${e.toString()}');
    }
  }

  /// Removes the feature directory.
  void _removeFeatureDirectory(String pathFeature) {
    deleteDir(pathFeature);
  }

  /// Formats the code after removal.
  Future<void> _formatCode() async {
    final paths = <String>[];
    paths.add('.');

    await ModularHelper.format(paths);
  }

  /// Handles errors with consistent messaging.
  void _handleError(String message) {
    StatusHelper.failed(message);
  }
}
