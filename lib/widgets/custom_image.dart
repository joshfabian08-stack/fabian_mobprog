import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String? image;
  final double? width;
  final double? height;

  const CustomImage({
    super.key,
    this.image,
    this.width,
    this.height,
  });

  Widget fallback() {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFF3A3B3C),
      child: const Center(
        child: Icon(
          Icons.person,
          size: 30,
          color: Colors.white70,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final path = image?.trim() ?? '';

    if (path.isEmpty) {
      return fallback();
    }

    if (path.startsWith('https://') ||
        path.startsWith('http://')) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return fallback();
        },
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return fallback();
      },
    );
  }
}