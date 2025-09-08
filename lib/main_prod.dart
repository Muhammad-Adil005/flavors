import 'flavor_config.dart';
import 'main_common.dart';

//flutter run -t lib/main_prod.dart --flavor prod

void main() {
  mainCommon(
    flavor: Flavor.prod,
    baseUrl: "https://prod.example.com",
    name: "Prod",
  );
}
