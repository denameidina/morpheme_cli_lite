import 'package:morpheme_cli_lite/dependency_manager.dart';

class FeatureService {
  void createFeaturePackage(String featurePath, String featureName) {
    createDir(join(featurePath, 'data'));
    createDir(join(featurePath, 'data', 'datasources'));
    createDir(join(featurePath, 'data', 'models'));
    createDir(join(featurePath, 'data', 'models', 'body'));
    createDir(join(featurePath, 'data', 'models', 'response'));
    createDir(join(featurePath, 'data', 'repositories'));
    createDir(join(featurePath, 'domain'));
    createDir(join(featurePath, 'domain', 'entities'));
    createDir(join(featurePath, 'domain', 'repositories'));
    createDir(join(featurePath, 'domain', 'usecases'));
    createDir(join(featurePath, 'presentation'));
    createDir(join(featurePath, 'presentation', 'bloc'));
    createDir(join(featurePath, 'presentation', 'cubit'));
    createDir(join(featurePath, 'presentation', 'pages'));
    createDir(join(featurePath, 'presentation', 'widgets'));
  }
}
