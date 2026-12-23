import 'package:flutter/material.dart';

enum CustomTextType { title, body, label }

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.text,
    this.type = CustomTextType.body,
    this.opacity = 1,
    this.maxLines = 100,
  });

  final String text;
  final CustomTextType type;
  final double opacity;

  /// Text beyond this many lines is ellipsized. `null` shows all of it.
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Opacity(
      opacity: opacity,
      child: Text(
        text,
        style: switch (type) {
          CustomTextType.title => textTheme.titleMedium,
          CustomTextType.body => textTheme.bodyMedium,
          CustomTextType.label => textTheme.labelMedium,
        },
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
      ),
    );
  }
}
