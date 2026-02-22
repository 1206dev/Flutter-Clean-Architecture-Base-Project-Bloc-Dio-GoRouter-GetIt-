import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  const AppImage.asset({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color,
  }) : isNetwork = false;

  const AppImage.network({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
  }) : isNetwork = true;

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final bool isNetwork;

  @override
  Widget build(BuildContext context) {
    if (isNetwork) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        color: color,
        errorBuilder: (context, error, stackTrace) => _placeholder(),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _placeholder();
        },
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      color: color,
    );
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: Icon(
        Icons.image_outlined,
        color: Colors.grey[400],
        size: 24,
      ),
    );
  }
}
