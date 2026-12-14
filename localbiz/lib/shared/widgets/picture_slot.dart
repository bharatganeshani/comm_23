import 'package:flutter/material.dart';

class PictureSlot extends StatelessWidget {
  const PictureSlot({
    super.key,
    required this.imageUrl,
    this.height = 170,
    this.width,
    this.radius = 12,
    this.placeholderLabel = 'Shop photo',
  });

  final String? imageUrl;
  final double height;
  final double? width;
  final double radius;
  final String placeholderLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).dividerTheme.color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: Image.network(
                imageUrl!,
                width: width ?? double.infinity,
                height: height,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildPlaceholder(context),
              ),
            )
          : _buildPlaceholder(context),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Center(
      child: Text(
        placeholderLabel,
        style: TextStyle(
          color: Theme.of(context).textTheme.bodyMedium?.color,
          fontSize: 14,
          fontFamily: 'InstrumentSans',
        ),
      ),
    );
  }
}