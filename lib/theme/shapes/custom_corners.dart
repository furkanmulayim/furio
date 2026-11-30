import 'package:material_ui/material_ui.dart';

abstract final class CustomCorners {
  static const chip = BorderRadius.all(Radius.circular(10));
  static const control = BorderRadius.all(Radius.circular(14));
  static const panel = BorderRadius.all(Radius.circular(22));
  static const sheet = BorderRadius.vertical(top: Radius.circular(30));
  static const badge = BorderRadius.all(Radius.circular(100));
}
