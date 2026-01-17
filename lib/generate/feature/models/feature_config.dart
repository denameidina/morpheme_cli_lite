/// Configuration model for feature generation.
///
/// This class encapsulates all the parameters needed for generating a new feature module.
class FeatureConfig {
  /// The name of the feature being created.
  final String featureName;

  /// The path where the feature will be created.
  final String featurePath;

  /// Creates a new FeatureConfig instance.
  ///
  /// All parameters are required to ensure complete configuration.
  FeatureConfig({
    required this.featureName,
    required this.featurePath,
  });

  @override
  String toString() {
    return 'FeatureConfig(featureName: $featureName, featurePath: $featurePath)';
  }
}
