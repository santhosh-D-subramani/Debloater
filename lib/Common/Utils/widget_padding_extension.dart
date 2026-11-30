import 'package:flutter/material.dart';

extension PaddingExtention on Widget {
  Widget withPadding({
    double? right,
    double? left,
    double? top,
    double? bottom,
    double? padding,
    double? vertical,
    double? horizontal,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: top ?? vertical ?? padding ?? 0,
        bottom: bottom ?? vertical ?? padding ?? 0,
        left: left ?? horizontal ?? padding ?? 0,
        right: right ?? horizontal ?? padding ?? 0,
      ),
      child: this,
    );
  }
}