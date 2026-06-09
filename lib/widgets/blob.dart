import 'package:flutter/material.dart';

class Blob extends StatelessWidget {
  final double size;
  final List<Color> colors;
  const Blob({Key? key, required this.size, required this.colors})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: RadialGradient(colors: colors),
        shape: BoxShape.circle,
      ),
    );
  }
}
