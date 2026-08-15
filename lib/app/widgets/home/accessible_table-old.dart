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
        child: ExcludeSemantics(child: Scrollbar(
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
                      label: ExcludeSemantics(child: Text('অটিজম', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('শারীরিক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('দৃষ্টি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('বাক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('বুদ্ধি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('শ্রবণ প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('শ্রবণদৃষ্টি প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('সেরিব্রালপালসি', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('বহুমাত্রিক প্রতিবন্ধিতা', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('ডাউন সিনড্রম', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('অন্যান্য', style: TextStyle(fontWeight: FontWeight.bold))),
                    ),
                    DataColumn(
                      label: ExcludeSemantics(child: Text('মোট', style: TextStyle(fontWeight: FontWeight.bold))),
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
                                  child: ExcludeSemantics(child: Text(
                                      '${data.gender}',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text(
                                      '${data.autism??0}',
                                      style: Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.physicalDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.longtermmentalillnessDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.visualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.vocalDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.intellectualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.hearingDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.hearingandVisualDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.cerebralPalsy??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.multipleDisability??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.downSyndrome??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.others??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
                          DataCell(
                              Container(
                                  alignment: AlignmentDirectional.center,
                                  child: ExcludeSemantics(child: Text('${data.totalNo??0}', style: Theme.of(context).textTheme.bodyLarge,)))),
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
