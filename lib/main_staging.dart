import 'flavor_config.dart';
import 'main_common.dart';

//flutter run -t lib/main_staging.dart --flavor staging
void main() {
  mainCommon(
    flavor: Flavor.staging,
    baseUrl: "https://staging.example.com",
    name: "Staging",
  );
}
