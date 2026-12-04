import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'elevated',
    this.fontColor = APP_TEXT_DARK,
    this.outlineColor = APP_TEXT_MUTED,
    this.backgroundColor = APP_LIGHT_PRIMARY,
  });

  final String buttonName;
  final VoidCallback? onPressed;
  final String buttonType;
  final Color fontColor;
  final Color outlineColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final String normalizedType = buttonType.trim().toLowerCase();
    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: 18.w,
      vertical: 9.h,
    );
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final Widget label = CustomFont(
      text: buttonName,
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: fontColor,
    );

    if (normalizedType == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
          backgroundColor: APP_SURFACE,
        ),
        child: label,
      );
    }

    if (normalizedType == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(padding: padding, shape: shape),
        child: label,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor,
        foregroundColor: fontColor,
        elevation: 0,
      ),
      child: label,
    );
  }
}
