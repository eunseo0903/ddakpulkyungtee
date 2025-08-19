import 'package:ddakpulkyungtee/constants/constant_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? textController;
  final TextInputAction? textInputAction;
  final TextInputType? keyBoardType;
  final AutovalidateMode? autoValidateMode;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final Color? textColor;
  final bool? obscureText;
  final bool? isCursorEnable;
  final VoidCallback? callbackSuffix;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  bool? readOnly;
  int? maxLength;
  int? minLines;
  int? maxLines;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmmited;
  final Color? textBorderColor;
  final Color? textFieldLight;
  final Color? textFieldDark;
  final Color? textColorHint;
  final Color? fillColor;
  final Color? enableBorderColor;
  final double? radious;
  final List<TextInputFormatter>? inputFormatters;
  final double? radiousFouse;
  OutlineInputBorder? border;




  AppTextField(
      {
        super.key,
      this.keyBoardType,
      this.autoValidateMode,
      this.textInputAction,
        this.textController,
      required this.hintText,
      this.prefixIcon,
      this.suffixIcon,
        this.onTap,
        this.onSubmmited,
      this.textColor,
      this.obscureText,
      this.callbackSuffix,
      this.suffix,
      this.validator,
      this.readOnly,
      this.isCursorEnable,
      this.maxLength,
      this.onChanged,
      this.textBorderColor,
      this.textFieldLight,
      this.textFieldDark,
      this.textColorHint,
      this.fillColor,
      this.enableBorderColor,
        this.minLines,
        this.maxLines,
        this.border,
        this.inputFormatters,
      this.radious, this.radiousFouse});





  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyBoardType,
      readOnly: readOnly ?? false,
      textAlign: TextAlign.start,
      enabled: isCursorEnable ?? true,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: maxLines,
      autovalidateMode: autoValidateMode,
      validator: validator,
      textInputAction: textInputAction,
      onTap:onTap,
      onChanged: onChanged,
      obscureText: obscureText ?? false,
      controller: textController,
      onFieldSubmitted: onSubmmited,
      inputFormatters: inputFormatters ?? [],
      style: TextStyle(
        color: textColor ?? const Color(0xff4a709c),
        fontFamily:  ConstantString.lexend,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: border ?? OutlineInputBorder(
          borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(12)

        ),
        focusedErrorBorder: border ?? OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(12)
        ),
        focusedBorder: border ?? OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(12)
        ),
        fillColor: const Color(0xffe8edf5),
        filled: true,
        hintText: hintText,
        suffix: suffix,
        hintStyle: TextStyle(
          fontFamily:  ConstantString.lexend,
          color: textColorHint ?? const Color(0xff4a709c),
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixIconConstraints: const BoxConstraints(
          maxHeight: double.maxFinite,
        ),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 10, horizontal: 16),

      ),
    );
  }
}
