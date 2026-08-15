import 'package:flutter/material.dart';

import '../../../data/model/dis_status.dart';

class AccessibleTableExampleOld extends StatefulWidget {
  DisStatus disStatus;

  AccessibleTableExampleOld(
      {Key? key, required this.disStatus})
      : super(key: key);

  @override
  State<AccessibleTableExampleOld> createState() => _AccessibleTableExampleOldState();
}

class _AccessibleTableExampleOldState extends State<AccessibleTableExampleOld> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Semantics(
          label: 'User Data Table. Scroll horizontally and vertically.',
          child: Scrollbar(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  border: TableBorder.all(
                    color: Colors.black,
                    width: 1,
                  ),
                  columnSpacing: 20,
                  //headingRowHeight: ,
                  headingRowColor: MaterialStateColor.resolveWith(
                          (states) => Colors.blue.shade100),
                  dataRowHeight: 60,
                  columns: [
                    DataColumn(
                      label: Text('লিঙ্গ', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'অটিজম',
                          child: Text('অটিজম', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'শারীরিক প্রতিবন্ধিতা',
                          child: Text('শারীরিক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা',
                          child: Text('দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'দৃষ্টি প্রতিবন্ধিতা',
                          child: Text('দৃষ্টি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'বাক প্রতিবন্ধিতা',
                          child: Text('বাক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'বুদ্ধি প্রতিবন্ধিতা',
                          child: Text('বুদ্ধি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'শ্রবণ প্রতিবন্ধিতা',
                          child: Text('শ্রবণ প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'শ্রবণদৃষ্টি প্রতিবন্ধিতা',
                          child: Text('শ্রবণদৃষ্টি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'সেরিব্রালপালসি',
                          child: Text('সেরিব্রালপালসি', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'বহুমাত্রিক প্রতিবন্ধিতা',
                          child: Text('বহুমাত্রিক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'ডাউন সিনড্রম',
                          child: Text('ডাউন সিনড্রম', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'অন্যান্য',
                          child: Text('অন্যান্য', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: Semantics(
                          label: 'মোট',
                          child: Text('মোট', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                  ],
                  rows:[
                      ...widget.disStatus.userEntities
                          .map((data) => DataRow(
                        cells: [
                          DataCell(
                              Container(
                                  //color: Colors.blue.shade100,
                                  //padding: EdgeInsets.only(left: 0),
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender}',
                                    child: Text(
                                      '${data.gender}',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label:  '${data.gender} অটিজম ${data.autism??0}' ,
                                    child: Text(
                                      '${data.autism??0}',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} শারীরিক প্রতিবন্ধিতা ${data.physicalDisability??0}',
                                      child: Text('${data.physicalDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা ${data.longtermmentalillnessDisability??0}',
                                      child: Text('${data.longtermmentalillnessDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} দৃষ্টি প্রতিবন্ধিতা ${data.visualDisability??0}',
                                      child: Text('${data.visualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} বাক প্রতিবন্ধিতা ${data.vocalDisability??0}',
                                      child: Text('${data.vocalDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                      label:'${data.gender} বুদ্ধি প্রতিবন্ধিতা ${data.intellectualDisability??0}',
                                      child: Text('${data.intellectualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} শ্রবণ প্রতিবন্ধিতা ${data.hearingDisability??0}',
                                      child: Text('${data.hearingDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} শ্রবণদৃষ্টি প্রতিবন্ধিতা ${data.hearingandVisualDisability??0}',
                                      child: Text('${data.hearingandVisualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                    label: '${data.gender} সেরিব্রালপালসি ${data.cerebralPalsy??0}',
                                      child: Text('${data.cerebralPalsy??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                      label: '${data.gender} বহুমাত্রিক প্রতিবন্ধিতা ${data.multipleDisability??0}',
                                      child: Text('${data.multipleDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                      label: '${data.gender} ডাউন সিনড্রম ${data.downSyndrome??0}',
                                      child: Text('${data.downSyndrome??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                      label: '${data.gender} অন্যান্য ${data.others??0}',
                                      child: Text('${data.others??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: Semantics(
                                      label: '${data.gender} মোট ${data.totalNo??0}',
                                      child: Text('${data.totalNo??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                        ],
                      ))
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
