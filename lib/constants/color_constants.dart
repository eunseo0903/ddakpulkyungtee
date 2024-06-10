import 'dart:ui';

import 'package:flutter/cupertino.dart';

// 앱 컬러 셋
class ConstantColor{

  static Color appColor =  Color(0xff28c8cd);
  static Color appSubColor =  Color(0xff388274);
  static Color appBgBlack =  Color(0xff131514);
  static Color halfBlack =  Color(0x88131514);
  static Color hintTextColor=Color(0xff8e8e93);
  static Color textFieldColor=Color(0xff202020);
  static Color captionColor=Color(0xffff7765);
  static Color black20 = Color(0xff202020);

  static Color diaryGreen = Color(0xff8fd0bc);
  static Color diaryRed = Color(0xffff7765);
  static Color diaryWhite = Color(0xffd9d9d9);

  static Color gray738788 = Color(0xff738788);

  static Color black=Color(0xff000000);
  static Color white=Color(0xffffffff);
  static Color containerBackgroundColor=Color(0xff525050);
  static Color unselectedBarColor=Color(0xff525151);
  static Color barTextColor=Color(0xffb8b8b8);
  static Color secondaryActiveColor=Color(0xffa3a3da);
  static Color backBottomColor=Color(0xff313031);
  static Color back05Color=Color(0xff3d3f3c);
  static Color back9aColor=Color(0xff9a9a9a);
  static Color back4142Color=Color(0xff414247);
  static Color back5253Color=Color(0xff525359);
  static Color back313031Color=Color(0xff313031);
  static Color yellowTextColor=Color(0xffFDD43F);
  static Color back9d9d9Color=Color(0xffd9d9d9);
  static Color greenColor=Color(0xff6eb899);
  static Color yellowLinarColor=Color(0xfff2af59);
  static Color greyColor=Color(0xfff3f3f3);

  static LinearGradient gyroModeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xff19c4cb),
      Color(0xff92E5De),
    ],
  );

  static LinearGradient piModeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xff1980cb),
      Color(0xff92d6e5),
    ],
  );
}