import 'package:morpheme_cli_lite/constants.dart';
import 'package:morpheme_cli_lite/dependency_manager.dart';

import '../../helper/helper.dart';
import 'helpers/path_helper.dart';

/// Command to remove test helper files from the project.
///
/// This command removes test helper files:
/// - Deletes bundle_test.dart files
/// - Removes coverage_helper_test.dart files
///
/// Usage:
/// ```
/// morpheme_lite remove-test
/// morpheme_lite remove-test --feature <feature_name>
/// ```
class RemoveTestCommand extends Command {
  RemoveTestCommand() {
    argParser.addOption(
      'feature',
      abbr: 'f',
      help: 'Remove tests from a specific feature (optional)',
    );
  }

  @override
  String get name => 'remove-test';

  @override
  String get description => 'Remove test helper files from the project.';

  @override
  String get category => Constants.generate;

  @override
  void run() async {
    final String? feature = argResults?['feature']?.toString().snakeCase;

    try {
      if (feature != null) {
        _deleteTestHelpersForPath(PathHelper.getFeatureTestPath(feature));
      } else {
        _deleteTestHelpersForPath(current);
      }

      StatusHelper.success('Successfully removed test helper files');
    } catch (e) {
      _handleError('Failed to remove test helper files: ${e.toString()}');
    }
  }

  /// Deletes test helper files from the specified path.
  void _deleteTestHelpersForPath(String path) {
    final files = find(
      'bundle_test.dart',
      workingDirectory: path,
      recursive: true,
      types: [Find.file],
    ).toList();

    for (var i = 0; i < files.length; i++) {
      delete(files[i]);
    }

    final fileCoverages = find(
      'coverage_helper_test.dart',
      workingDirectory: path,
      recursive: true,
      types: [Find.file],
    ).toList();

    for (var i = 0; i < fileCoverages.length; i++) {
      delete(fileCoverages[i]);
    }
  }

  /// Handles errors with consistent messaging.
  void _handleError(String message) {
    StatusHelper.failed(message);
  }
}
