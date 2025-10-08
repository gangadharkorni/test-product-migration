import 'package:flutter/material.dart';

abstract class PJColors extends ThemeExtension<PJColors> {
  PJColors({
    required this.black50,
    required this.black100,
    required this.black300,
    required this.black400,
    required this.black500,
    required this.black700,
    required this.black900,
    required this.blue700,
    required this.blue800,
    required this.blue900,
    required this.blueBase,
    required this.green50,
    required this.green700,
    required this.green800,
    required this.green900,
    required this.greenBase,
    required this.lavendar700,
    required this.lavendar800,
    required this.lavendar900,
    required this.lavendarBase,
    required this.maroon700,
    required this.maroon800,
    required this.maroon900,
    required this.maroonBase,
    required this.orangeBase,
    required this.orange10,
    required this.papaGreen700,
    required this.papaGreen800,
    required this.papaGreen900,
    required this.papaGreenBase,
    required this.pepperonciniGreen700,
    required this.pepperonciniGreen800,
    required this.pepperonciniGreen900,
    required this.pepperonciniGreenBase,
    required this.purple700,
    required this.purple800,
    required this.purple900,
    required this.purpleBase,
    required this.doughie100,
    required this.doughie700,
    required this.doughie800,
    required this.doughie900,
    required this.doughieBase,
    required this.red50,
    required this.red600,
    required this.red700,
    required this.red800,
    required this.red900,
    required this.redBase,
    required this.teal700,
    required this.teal800,
    required this.teal900,
    required this.tealBase,
  });

  Color black50;
  Color black100;
  Color black300;
  Color black400;
  Color black500;
  Color black700;
  Color black900;

  Color blue700;
  Color blue800;
  Color blue900;
  Color blueBase;

  Color green50;
  Color green700;
  Color green800;
  Color green900;
  Color greenBase;

  Color lavendar700;
  Color lavendar800;
  Color lavendar900;
  Color lavendarBase;

  Color maroon700;
  Color maroon800;
  Color maroon900;
  Color maroonBase;

  Color orangeBase;
  Color orange10;

  Color papaGreen700;
  Color papaGreen800;
  Color papaGreen900;
  Color papaGreenBase;

  Color pepperonciniGreen700;
  Color pepperonciniGreen800;
  Color pepperonciniGreen900;
  Color pepperonciniGreenBase;

  Color purple700;
  Color purple800;
  Color purple900;
  Color purpleBase;

  Color doughie100;
  Color doughie700;
  Color doughie800;
  Color doughie900;
  Color doughieBase;

  Color red50;
  Color red600;
  Color red700;
  Color red800;
  Color red900;
  Color redBase;

  Color teal700;
  Color teal800;
  Color teal900;
  Color tealBase;

  @override
  ThemeExtension<PJColors> copyWith() => this;

  @override
  ThemeExtension<PJColors> lerp(covariant ThemeExtension<PJColors>? other, double t) => this;
}
