import 'package:morpheme_cli_lite/constants.dart';
import 'package:morpheme_cli_lite/dependency_manager.dart';
import 'package:morpheme_cli_lite/helper/helper.dart';

/// Formats Dart source code across project modules.
///
/// The FormatCommand applies consistent code formatting to Dart files
/// using the `dart format` tool. It supports targeting specific
/// features, or formatting the entire project.
///
/// ## Usage
///
/// Format entire project:
/// ```bash
/// morpheme_lite format
/// ```
///
///
/// Format specific feature:
/// ```bash
/// morpheme_lite format --feature-name user_profile
/// ```
///
/// ## Options
///
/// - `--feature-name, -f`: Target specific feature for formatting
///
/// ## Scope Rules
///
/// - Feature scope can be within an app or at project level
/// - App scope formats the entire app including its features
///
/// ## Dependencies
///
/// - Uses ModularHelper for multi-package formatting
/// - Requires dart format tool (included with Dart SDK)
///
/// ## Exceptions
///
/// Throws [FileSystemException] if target paths don't exist.
/// Throws [ProcessException] if dart format fails.
class FormatCommand extends Command {
  /// Creates a new instance of FormatCommand.
  ///
  /// Configures the command-line argument parser to accept:
  /// - `--feature-name, -f`: Specific feature to format
  FormatCommand() {
    argParser.addOption(
      'feature-name',
      abbr: 'f',
      help: 'Format Dart files for specific feature',
    );
  }

  @override
  String get name => 'format';

  @override
  String get description =>
      'Format Dart source code across all project modules.';

  @override
  String get category => Constants.project;

  @override
  void run() async {
    try {
      final config = _prepareConfiguration();
      if (!_validateConfiguration(config)) return;

      final pathsToFormat = _determinePaths(config);
      await _executeFormatting(pathsToFormat);
      _reportSuccess();
    } catch (e) {
      ErrorHandler.handleException(
        ProjectCommandError.buildFailure,
        e,
        'Code formatting failed',
      );
    }
  }

  /// Prepares the formatting configuration from command arguments.
  ///
  /// Extracts and normalizes feature names from
  /// command line arguments using snake_case conversion.
  ///
  /// Returns: Configuration map with normalized names and paths
  Map<String, dynamic> _prepareConfiguration() {
    final featureName =
        (argResults?['feature-name'] as String? ?? '').snakeCase;

    final pathFeature = join(current, 'features', featureName);

    return {
      'featureName': featureName,
      'pathFeature': pathFeature,
    };
  }

  /// Validates the formatting configuration.
  ///
  /// Checks that specified features exist
  /// before attempting to format them.
  ///
  /// Parameters:
  /// - [config]: Configuration map containing paths and names
  ///
  /// Returns: true if validation passes, false otherwise
  bool _validateConfiguration(Map<String, dynamic> config) {
    final featureName = config['featureName'] as String;
    final pathFeature = config['pathFeature'] as String;

    if (featureName.isNotEmpty && !exists(pathFeature)) {
      StatusHelper.failed(
        'Feature "$featureName" does not exist',
        suggestion: 'Create the feature first or check the feature name',
        examples: ['morpheme_lite feature $featureName', 'ls features/'],
      );
      return false;
    }

    return true;
  }

  /// Determines which paths should be formatted based on configuration.
  ///
  /// Applies formatting scope rules to determine the appropriate
  /// paths for the dart format operation.
  ///
  /// Parameters:
  /// - [config]: Configuration map containing path information
  ///
  /// Returns: List of paths to format
  List<String> _determinePaths(Map<String, dynamic> config) {
    final featureName = config['featureName'] as String;
    final pathFeature = config['pathFeature'] as String;

    // Determine scope based on specified parameters
    if (featureName.isNotEmpty) {
      // Feature-specific formatting in project
      return [pathFeature];
    } else {
      // Project-wide formatting (empty list signals ModularHelper to format all)
      return [];
    }
  }

  /// Executes the code formatting operation.
  ///
  /// Uses ModularHelper to apply dart format to the specified
  /// paths or the entire project if no specific paths are given.
  ///
  /// Parameters:
  /// - [paths]: List of paths to format (empty for project-wide)
  Future<void> _executeFormatting(List<String> paths) async {
    await ModularHelper.format(paths);
  }

  /// Reports successful completion of the formatting operation.
  ///
  /// Displays a success message indicating that code formatting
  /// has completed successfully.
  void _reportSuccess() {
    StatusHelper.success('morpheme_lite format');
  }
}
