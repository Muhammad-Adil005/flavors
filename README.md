# flavors

A new Flutter project.

## Getting Started

Youtube link :> https://www.youtube.com/watch?v=EyQfuKvVUGY

Medium Link :> https://medium.com/@animeshjain/build-flavors-in-flutter-android-and-ios-with-different-firebase-projects-per-flavor-27c5c5dac10b

https://medium.com/@developerjamiu/mastering-flutter-flavors-tailoring-your-app-for-multiple-environments-92c65cd98638

Reference Project

https://github.com/sreejithtmurali/flutter_flavor_trail

flutter_flavor_trail
Think of flavors like different versions of the same app. 👉 For example:

🔹A Dev version (for testing, using test APIs).

🔹A Staging version (for QA team, using staging APIs).

🔹A Production version (for real users, using live APIs).

Even though all these versions share the same code, each can have:

🔹Different app names (e.g., MyApp Dev, MyApp).

🔹Different package IDs (so they can be installed together).

🔹Different API base URLs (dev server vs. live server).

🔹Even different app icons.

🟢 Why do we need flavors?

Developers can test without touching the live version.

QA team can use a staging app to check features before release.

Live users always get a stable production version.
🟢 Simple Example

Let’s say you are building an E-Commerce app.

🔹In Dev flavor:

App Name → "ShopEasy (Dev)"

API URL → https://dev.api.shopeasy.com
🔹In Prod flavor:

App Name → "ShopEasy"

API URL → https://api.shopeasy.com
Both apps share the same Flutter code, but they run with different settings.

👉 In short: Flutter flavors = multiple environments (Dev/Staging/Prod) inside one app project.
Implementation Steps

🔹Create separate entry files in lib/

🔹Example: main_dev.dart, main_prod.dart

🔹Each file defines its environment (e.g., DEV, PROD).

Update Android configuration

🔹Open android/app/build.gradle

🔹Add flavorDimensions "app"

🔹Define productFlavors { dev { ... } prod { ... } }

🔹Use different applicationId for each flavor.

Update iOS configuration

🔹Open Xcode → Manage Schemes

🔹Duplicate scheme → name them dev, prod

🔹Update bundle identifier per flavor (com.example.myapp.dev, com.example.myapp).

Run flavors from CLI

🔹flutter run --flavor dev -t lib/main_dev.dart

🔹flutter run --flavor prod -t lib/main_prod.dart

Build release APK/IPA per flavor

🔹flutter build apk --flavor dev -t lib/main_dev.dart

🔹flutter build apk --flavor prod -t lib/main_prod.dart

Optional (but recommended)

🔹Use different app icons per flavor (flutter_launcher_icons).

🔹Use environment-specific configs (API URLs, keys) via flutter_dotenv or environment_config.

🔹Set app names differently in AndroidManifest.xml and Info.plist.

