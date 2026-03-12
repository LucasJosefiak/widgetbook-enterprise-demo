import 'package:shadcn_flutter/shadcn_flutter.dart';

class AppTheme {
  static ThemeData light() => ThemeData(
        colorScheme: ColorSchemes.lightZinc,
        radius: 0.5,
      );

  static ThemeData dark() => ThemeData(
        colorScheme: ColorSchemes.darkZinc,
        radius: 0.5,
      );
}
