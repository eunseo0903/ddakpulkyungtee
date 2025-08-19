import 'package:flutter/material.dart';

import '../constants/constant_string.dart';


class AppText extends StatelessWidget {
  TextDecoration? textDecoration;
  String text;
  Color? color;
  double? fontSize;
  FontWeight? fontWeight;
  String? fontFamily;
  TextAlign? textAlign;
  TextOverflow? overflow = TextOverflow.ellipsis;
  int? maxLine;
  int? maxLength;
  double? height;
  double? width;

  AppText(
      {super.key,
        required this.text,
        this.color,
        this.fontFamily,
        this.height,
        this.textAlign,
        this.overflow,
        this.maxLine,
        this.fontSize,
        this.fontWeight,
        this.width,
        this.maxLength,
        this.textDecoration});

  @override
  Widget build(BuildContext context) {

    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLine,
      style: TextStyle(
        height: height,
        decoration: textDecoration ?? TextDecoration.none,
        decorationColor: color ?? const Color(0xff0d141c),
        fontFamily: fontFamily ?? ConstantString.lexend,
        fontSize: fontSize ?? 16,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? const Color(0xff0d141c),
      ),
    );
  }
}
