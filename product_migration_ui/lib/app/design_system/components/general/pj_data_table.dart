import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/design_system.dart';

class PJDataTableRow {
  PJDataTableRow({required this.label, required this.value});

  final String label;
  final String value;
}

class PJDataTable extends StatelessWidget {
  const PJDataTable({required this.rows, super.key});

  final List<PJDataTableRow> rows;

  @override
  Widget build(BuildContext context) => Table(
    border: TableBorder.all(color: context.pjColors.black300),
    columnWidths: <int, TableColumnWidth>{
      for (final entry in rows.asMap().entries) ...{entry.key: const FlexColumnWidth()},
    },
    children: rows
        .map(
          (row) => TableRow(
            children: [
              Padding(padding: EdgeInsets.all(PJPaddingValue.xxs.value), child: PJSarabunText.bodyCopyDefault(row.label)),
              Container(
                color: context.pjColors.black100,
                padding: EdgeInsets.all(PJPaddingValue.xxs.value),
                child: PJSarabunText.bodyCopyDefault(row.value, textAlign: TextAlign.right),
              ),
            ],
          ),
        )
        .toList(),
  );
}
