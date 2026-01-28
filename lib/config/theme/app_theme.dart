import 'package:flutter/material.dart';

const Color _customColor = Color(0xff123456);

const List <Color> _colorThemes = [
  _customColor,
  Colors.blue,
  Colors.teal,
  Colors.tealAccent,
  Colors.blueAccent,
  Colors.cyanAccent,
  Colors.green,
];

class AppTheme {

  final int selectedColor;

  AppTheme({
    this.selectedColor = 0
  }): assert (selectedColor >= 0, 'Colors must be between 0 and ${ _colorThemes.length }.'),
      assert (selectedColor <= _colorThemes.length - 1, 'Colors must be between 0 and ${ _colorThemes.length }')
  ; 

  ThemeData theme () {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
      // brightness: Brightness.dark
    );
  }

}