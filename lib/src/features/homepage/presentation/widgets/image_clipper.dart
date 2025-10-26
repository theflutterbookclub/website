import 'dart:math';

import 'package:flutter/material.dart';


class ImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(size.width, 0);
    path.lineTo(size.width * 0.5, 0.0);

    path.arcTo(
      Rect.fromCircle(center: Offset(size.width * 0.5, size.height * 0.5), radius: size.width * 0.5),
      -pi,
      -3 * pi,
      false
    );

    // path.lineTo(size.width, 0.0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
