import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';

/// Equal-width column row shared by invoice-line headings and value cells.
class InvoiceLineColumnRow extends StatelessWidget {
  const InvoiceLineColumnRow({
    super.key,
    required this.cells,
    this.padding = EdgeInsets.zero,
    this.gap = AppSpacing.s4,
  });

  final List<Widget> cells;
  final EdgeInsetsGeometry padding;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (var index = 0; index < cells.length; index++)
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index == cells.length - 1 ? 0 : gap,
                ),
                child: cells[index],
              ),
            ),
        ],
      ),
    );
  }
}
