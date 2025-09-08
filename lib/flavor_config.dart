enum Flavor { dev, staging, prod }

class FlavorConfig {
  final Flavor flavor;
  final String baseUrl;
  final String name;

  // step 3 create nullable private singleton object
  static FlavorConfig? _instance;

  // step2 create private constructor FlavorConfig._
  FlavorConfig._({
    required this.flavor,
    required this.baseUrl,
    required this.name,
  });

  // step 4 create a factory Constructor
  factory FlavorConfig({
    required Flavor flavor,
    required String baseUrl,
    required String name,
  }) {
    _instance ??= FlavorConfig._(flavor: flavor, baseUrl: baseUrl, name: name);
    return _instance!;
  }

  // step 5 create getter _instance
  static FlavorConfig get instance {
    if (_instance == null) {
      throw Exception("FlavorConfig not initialized");
    }
    return _instance!;
  }

  // step 6 create methods to check mode
  static bool isDev() => instance.flavor == Flavor.dev;
  static bool isProd() => instance.flavor == Flavor.prod;
  static bool isStaging() => instance.flavor == Flavor.staging;
}
