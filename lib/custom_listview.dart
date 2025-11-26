// Displays a non-scrollable list of fixed number of items with spacing.
import 'package:flutter/material.dart';

class CustomList extends StatelessWidget {
  final List<String> items;
  final int visibleItemCount; // Number of items visible in the parent
  final double itemHeight; // Not used directly but can be used for future optimization
  final double fontSize;
  final double separatorHeight;
  final EdgeInsets tilePadding;

  const CustomList({
    super.key,
    required this.items,
    required this.visibleItemCount,
    required this.itemHeight,
    required this.fontSize,
    required this.separatorHeight,
    required this.tilePadding,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: visibleItemCount, // Only render visible items
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(), // Prevent scrolling inside parent
      padding: EdgeInsets.zero,

      // Item builder
      itemBuilder: (context, index) {
        return Padding(
          padding: tilePadding,
          child: Text(
            items[index],
            style: TextStyle(height: 1, fontSize: fontSize),
          ),
        );
      },

      // Separator between list items
      separatorBuilder: (context, index) {
        return SizedBox(height: separatorHeight);
      },
    );
  }
}