// AdaptiveListView library
// This widget dynamically calculates how many items can be displayed
// based on the available height and shows a "+x more" indicator for overflow.
library adaptive_listview;

import 'package:adaptive_listview/custom_listview.dart';
import 'package:flutter/widgets.dart';

class AdaptiveListView extends StatefulWidget {
  final List<String> items; // List of items to display

  const AdaptiveListView({super.key, required this.items});

  @override
  State<AdaptiveListView> createState() => _AdaptiveListviewState();
}

class _AdaptiveListviewState extends State<AdaptiveListView> {
  // Constants that define look and spacing
  static const double eventTextFontSize = 18;
  static const double moreEventsIndicatorfontSize = 12;
  static const EdgeInsets defaultPadding = EdgeInsets.all(2);
  static const double defaultTileBorderWidth = 1;
  static const double columnSpacing = 12;
  static const double defaultSeparatorHeight = 4;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraits) {
        // Height of a single text item based on font size + padding + border
        final double itemheight =
            eventTextFontSize +
            defaultPadding.top +
            defaultPadding.bottom +
            defaultTileBorderWidth * 2;

        // Height available to this widget
        final double currentContainerheight = constraits.maxHeight;

        // Height available for the ListView, excluding the "+more" label space
        final double mainListViewHeight =
            currentContainerheight -
            moreEventsIndicatorfontSize -
            columnSpacing;

        // Initial calculation of how many items fit based on full height
        int visibleItemCount = (mainListViewHeight / itemheight).floor();
        if (visibleItemCount > widget.items.length) {
          visibleItemCount = widget.items.length;
        }

        // Padding between items affects actual height used
        final double totalItemPadding =
            (visibleItemCount - 1) * defaultSeparatorHeight;

        // Recompute item height including separators
        final double actualItemHeight =
            itemheight + (totalItemPadding / visibleItemCount);

        // Final visible item count based on actual height
        int actualVisibleItemCount = (mainListViewHeight / actualItemHeight).floor();
        if (actualVisibleItemCount > widget.items.length) {
          actualVisibleItemCount = widget.items.length;
        }

        // Calculate how many items overflow and cannot be displayed
        final int invisibleItemCount =
            widget.items.length - actualVisibleItemCount;

        return SizedBox(
          height: currentContainerheight,
          child: Column(
            spacing: 8,
            children: [
              // Show list only if there is space
              if (actualVisibleItemCount > 0 &&
                  currentContainerheight >=
                      (moreEventsIndicatorfontSize + columnSpacing))
                Flexible(
                  child: CustomList(
                    items: widget.items,
                    visibleItemCount: actualVisibleItemCount,
                    itemHeight: itemheight,
                    fontSize: eventTextFontSize,
                    separatorHeight: defaultSeparatorHeight,
                    tilePadding: defaultPadding,
                  ),
                ),

              // Show "+x More" indicator if items are hidden
              if (invisibleItemCount > 0 &&
                  currentContainerheight >=
                      (moreEventsIndicatorfontSize + columnSpacing))
                Text(
                  '+$invisibleItemCount More',
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(height: 1),
                ),
            ],
          ),
        );
      },
    );
  }
}


