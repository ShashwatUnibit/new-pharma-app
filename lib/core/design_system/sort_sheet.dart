import 'package:drHeals/core/design_system/app_bottom_sheet.dart';
import 'package:drHeals/core/design_system/radio_mark.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Opens the "Sort By" sheet. Completes with the tapped option, or null when it is closed.
Future<String?> showSortSheet(BuildContext context, {required List<String> options, required String selected}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: false,
    clipBehavior: Clip.antiAlias,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * AppSizes.bottomSheetMaxHeightFactor,
    ),
    builder: (sheetContext) => AppBottomSheet(
      title: 'Sort By',
      fillHeight: false,
      child: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.only(top: 6, bottom: 10 + MediaQuery.paddingOf(sheetContext).bottom),
        children: [
          for (final option in options)
            Semantics(
              inMutuallyExclusiveGroup: true,
              checked: option == selected,
              child: InkWell(
                onTap: () => Navigator.of(sheetContext).pop(option),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 60),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6, vertical: AppSpacing.s2),
                  child: Row(
                    spacing: AppSpacing.s3,
                    children: [
                      Expanded(
                        child: Text(
                          option,
                          style: sheetContext.textStyles.bodyLarge?.copyWith(fontSize: 15, height: 20 / 15),
                        ),
                      ),
                      RadioMark(selected: option == selected),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
