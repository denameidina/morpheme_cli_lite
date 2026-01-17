import 'package:morpheme_cli_lite/dependency_manager.dart';
import 'package:morpheme_cli_lite/generate/feature/services/feature_service.dart';
import 'package:morpheme_cli_lite/helper/modular_helper.dart';
import 'package:morpheme_cli_lite/helper/status_helper.dart';
import 'package:morpheme_cli_lite/generate/feature/models/feature_config.dart';

/// Orchestrates the feature generation workflow.
///
/// This class coordinates all the steps needed to create a new feature module,
/// delegating to specialized service classes for each operation.
class FeatureOrchestrator {
  /// Service for creating feature .
  final FeatureService _featureService;

  /// Creates a new FeatureOrchestrator instance.
  ///
  /// Initializes all required service dependencies.
  FeatureOrchestrator({
    FeatureService? featureService,
  }) : _featureService = featureService ?? FeatureService();

  /// Executes the complete feature generation workflow.
  ///
  /// This method coordinates all the steps needed to create a new feature module:
  /// 1. Create the feature package
  /// 6. Format code and run pub get
  ///
  /// Returns true if the generation was successful, false otherwise.
  Future<bool> execute(FeatureConfig config) async {
    try {
      printMessage('🚀 Creating feature package...');
      _featureService.createFeaturePackage(
          config.featurePath, config.featureName);

      printMessage('✨ Formatting code...');
      await ModularHelper.format([
        config.featurePath,
        join(current, 'lib'),
      ]);

      printMessage('📥 Running pub get...');

      return true;
    } catch (e) {
      StatusHelper.failed('Feature generation failed: $e');
      return false;
    }
  }
}
