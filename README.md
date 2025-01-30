# cogninue

A new Flutter project for graduation project.

### installation

`git clone https://github.com/Cognineu/cogninue-flutter.git`

and don't forget to:

* `flutter clean`
* `flutter pub get`
* `dart run build_runner build -d`

### colors

to use colors :

`ColorName.color;`

to add colors:

1. go to assets/colors/colors.xml
2. add the colors like this:

   `<color name = "<color_name>">#hex_color</color>`
3. and don't forget to execute this command in the CMD

   `fluttergen -c pubspec.yaml`

### Images

* To access the paths of the images: `Assets.images.imagename.path;`
* To use svg images : `Assets.images.imageName.svg()`

  * It is the same like `SvgPicture.asset("<image-path>")`
* To use the raster assets images  : `Assets.images.imageName.image()`

  * it is the same like `Image.Asset("<image path>")`
* To use the images for image providers : `Assets.images.imageName.provider()`

### Routes

- ensure that you have added the route of any page to `core/routes/appRoutes.dart`

### Network

* DioConfige class is a singleton class that you can use to get an instance of dio client object

### AppScreenUtils

* you can use AppScreenUtils to access the width or the height of your screen instead of using the `MediaQuery`.

## Important Notes:

- when dealing with text styles, please ensure that is already instantiated in `lib/core/constants/app_text_styles.dart`, and if it doesn't exist then add it.
- Don't forget to make comments for clarification
  - Each comment should have the date of the update and the reason for it.
- Add localizations to `core/localization/app_localization.dart`

## Lib folder architucture

```
C:.
│   main.dart
│
├───core
│   ├───localization
│   │       app_localization.dart
│   │
│   ├───network
│   │       dio_config.dart
│   │
│   ├───routes
│   │       app_routes.dart
│   │
│   ├───utils
│   │   │   app_snack_bar.dart
│   │   │   app_utils.dart
│   │   │   simple_observer.dart
│   │   │   validator_utils.dart
│   │   │
│   │   └───constants
│   │           app_strings.dart
│   │           app_text_styles.dart
│   │           constants.dart
│   │
│   └───widgets
│           custom_button.dart
│
├───features
│   ├───register
│   │   └───presentation
│   │       └───views
│   │           │   get_started_view.dart
│   │           │
│   │           └───widgets
│   └───splash
│       ├───data
│       └───presentation
│           └───views
│               │   splash_view.dart
│               │
│               └───widgets
│                       splash_view_body.dart
│
└───gen
        assets.gen.dart
        colors.gen.dart
        fonts.gen.dart
```
