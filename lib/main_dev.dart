import 'flavor_config.dart';
import 'main_common.dart';

// flutter run -t lib/main_dev.dart --flavor dev

// 📦 Android APK build:
// flutter build apk -t lib/main_dev.dart --flavor dev
// flutter build apk -t lib/main_staging.dart --flavor staging
// flutter build apk -t lib/main_prod.dart --flavor prod
//
// 🍏 iOS:
// flutter run -t lib/main_dev.dart --flavor dev
// flutter run -t lib/main_staging.dart --flavor staging
// flutter run -t lib/main_prod.dart --flavor prod
void main() {
  mainCommon(
    flavor: Flavor.dev,
    baseUrl: "https://dev.example.com",
    name: "Dev",
  );
}
