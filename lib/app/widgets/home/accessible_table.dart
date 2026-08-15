import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../../../data/model/dis_status.dart';

class AccessibleTableExample extends StatefulWidget {
  final DisStatus disStatus;

  const AccessibleTableExample({Key? key, required this.disStatus})
      : super(key: key);

  @override
  State<AccessibleTableExample> createState() =>
      _AccessibleTableExampleState();
}

class _AccessibleTableExampleState extends State<AccessibleTableExample> {
  @override
  Widget build(BuildContext context) {
    final dataList = widget.disStatus.userEntities;

    // Column headers (Gender)
    final genderColumns = dataList
        .map((e) => DataColumn(
      label: Semantics(
        header: true,
        child: Text(
          e.gender ?? '',
          style: const TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
        ),
      ),
    ))
        .toList();

    // Reusable row builder with strong accessibility
    DataRow buildRow(String title, Function(dynamic) valueGetter) {
      return DataRow(
        cells: [
          /// 🔹 Row Header (VERY IMPORTANT for accessibility)
          DataCell(
            Semantics(
              header: true,
              sortKey: const OrdinalSortKey(0),
              label: '$title সারি',
              child: Text(
                title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          /// 🔹 Data cells
          ...dataList.asMap().entries.map((entry) {
            final index = entry.key;
            final data = entry.value;
            final value = valueGetter(data) ?? 0;

            return DataCell(
              Semantics(
                sortKey: OrdinalSortKey((index + 1).toDouble()),

                /// 🔥 Natural sentence for screen readers
                label:
                '${data.gender} এর $title সংখ্যা $value',

                child: Center(
                  child: Text(
                    '$value',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ),
            );
          }).toList(),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Semantics(
        container: true,
        explicitChildNodes: true,

        /// 🔥 Better table description
        label:
        'প্রতিবন্ধিতা ভিত্তিক তথ্য টেবিল। অনুভূমিক ও উল্লম্বভাবে স্ক্রল করা যাবে। প্রথম সারি কলাম হেডার এবং প্রথম কলাম সারি হেডার।',

        child: Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: dataList.length * 98,
                child: DataTable(
                  border: TableBorder.all(
                    color: Colors.black,
                    width: 1,
                  ),
                  columnSpacing: 20,
                  headingRowColor: MaterialStateColor.resolveWith(
                          (states) => Colors.blue.shade100),
                  dataRowHeight: 60,
                
                  /// 🔹 Columns (first = type)
                  columns: [
                    DataColumn(
                      label: SizedBox(
                        width: 70,
                        child: Semantics(
                          header: true,
                          child: Text(
                            'ধরণ',
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle( fontSize: 12 ,fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    ...genderColumns,
                  ],
                
                  /// 🔹 Rows
                  rows: [
                    buildRow('অটিজম', (d) => d.autism),
                    buildRow('শারীরিক প্রতিবন্ধিতা',
                            (d) => d.physicalDisability),
                    buildRow(
                        'দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা',
                            (d) => d.longtermmentalillnessDisability),
                    buildRow('দৃষ্টি প্রতিবন্ধিতা',
                            (d) => d.visualDisability),
                    buildRow('বাক প্রতিবন্ধিতা',
                            (d) => d.vocalDisability),
                    buildRow('বুদ্ধি প্রতিবন্ধিতা',
                            (d) => d.intellectualDisability),
                    buildRow('শ্রবণ প্রতিবন্ধিতা',
                            (d) => d.hearingDisability),
                    buildRow('শ্রবণদৃষ্টি প্রতিবন্ধিতা',
                            (d) => d.hearingandVisualDisability),
                    buildRow('সেরিব্রালপালসি',
                            (d) => d.cerebralPalsy),
                    buildRow('বহুমাত্রিক প্রতিবন্ধিতা',
                            (d) => d.multipleDisability),
                    buildRow('ডাউন সিনড্রম',
                            (d) => d.downSyndrome),
                    buildRow('অন্যান্য', (d) => d.others),
                    buildRow('মোট', (d) => d.totalNo),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}