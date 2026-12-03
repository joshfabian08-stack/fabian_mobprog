import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.white,
    this.outlineColor = const Color(0xFF3A3B3C),
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (buttonType.toLowerCase() == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: fontColor,
          padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 25,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          side: BorderSide(color: outlineColor),
        ),
        child: Text(
          buttonName,
          style: TextStyle(
            color: fontColor,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0866FF),
        foregroundColor: fontColor,
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 25,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        buttonName,
        style: TextStyle(
          color: fontColor,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}