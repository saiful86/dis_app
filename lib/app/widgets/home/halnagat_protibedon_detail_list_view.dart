import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:flutter/material.dart';

class HalnagatInfoView extends StatefulWidget {

  DisStatus disStatus;
  final AnimationController mainScreenAnimationController;
  final Animation<double> mainScreenAnimation;

  HalnagatInfoView(
      {Key? key, required this.mainScreenAnimationController, required this.mainScreenAnimation, required this.disStatus})
      : super(key: key);

  @override
  _HalnagatInfoViewState createState() => _HalnagatInfoViewState();
}

class _HalnagatInfoViewState extends State<HalnagatInfoView>
    with TickerProviderStateMixin {

  late AnimationController animationController;
  //List<HalnagatProtibedonListData> mealsListData;

  @override
  void initState() {
    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    super.initState();
  }

  Future<bool> getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 50));
    return true;
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

   /* mealsListData = HalnagatProtibedonListData.getGenderCardDataList(widget.disStatus.male,widget.disStatus.female,widget.disStatus.thirdGender);*/

    return AnimatedBuilder(
      animation: widget.mainScreenAnimationController,
      builder: (BuildContext context, Widget? child) {
        return FadeTransition(
          opacity: widget.mainScreenAnimation,
          child: Transform(
            transform: Matrix4.translationValues(
                0.0, 30 * (1.0 - widget.mainScreenAnimation.value), 0.0),
            child: Container(
              margin: EdgeInsets.only(left: 10.0, right: 10.0, top: 16.0, bottom: 16.0),
              //height: 160,
              width: double.infinity,
              child: Row(
                children: [
                  FixedColumnWidget(),
                  ScrollableColumnWidget(widget.disStatus),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
}

class Team {
  Team({
     required this.position,
     required this.name,
  });

  final int position;
  final String name;
}

class FixedColumnWidget extends StatelessWidget {

  List<Team> teamsData = [
    Team(position: 1,  name: 'পুরুষ',),
    Team(position: 2,  name: 'মহিলা',),
    Team(position: 3,  name: 'হিজড়া',),
    Team(position: 4,  name: 'মোট',),
  ];

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columnSpacing: 10,
      //headingRowColor: MaterialStateProperty.all(Colors.green[300]),
      headingRowColor: MaterialStateProperty.all(Color(0xFF6F72CA)),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
          left: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
          bottom: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
        ),
      ),
      columns: [
        DataColumn(label: Text('লিঙ্গ',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
      ],
      rows: [
        ...teamsData.map((team) => DataRow(
          cells: [
            DataCell(Text(
              ' ${team.name}',
              style: TextStyle(fontWeight: FontWeight.bold),
            )),
          ],
        ))
      ],
    );
  }
}

/*
class ScrollableColumnWidget extends StatefulWidget {

  DisStatus disStatus;
  ScrollableColumnWidget(this.disStatus);

  @override
  State<ScrollableColumnWidget> createState() => _ScrollableColumnWidgetState();
}*/

class ScrollableColumnWidget extends StatelessWidget {

  DisStatus disStatus;

  ScrollableColumnWidget(this.disStatus);

/*  List<DisStatusEntity> teamsData = [
    DisStatusEntity(gender: "(১) পুরুষ", autism:47158,physicalDisability:956380,longtermmentalillnessDisability:65304,visualDisability:233470,vocalDisability:104471, intellectualDisability:118145,hearingDisability:61228,hearingandVisualDisability:7040,cerebralPalsy:67967, multipleDisability:134478,downSyndrome:3269,others: 10396,totalNo: 1809306),
    DisStatusEntity(gender: "(২) মহিলা",autism:29761,physicalDisability:535186,longtermmentalillnessDisability:43799,visualDisability:170675,vocalDisability:77200, intellectualDisability:86690,hearingDisability:51179,hearingandVisualDisability:5720,cerebralPalsy:43520, multipleDisability:97302,downSyndrome:2611,others: 7310,totalNo: 1150953),
    DisStatusEntity(gender: "(৩) হিজড়া",autism:53,physicalDisability:1309,longtermmentalillnessDisability:90,visualDisability:124,vocalDisability:103, intellectualDisability:240,hearingDisability:63,hearingandVisualDisability:5,cerebralPalsy:30, multipleDisability:127,downSyndrome:8,others: 623,totalNo: 2775),
    DisStatusEntity(gender: "Total",autism:76972,physicalDisability:1492875,longtermmentalillnessDisability:109193,visualDisability:404269,vocalDisability:181774, intellectualDisability:205075,hearingDisability:112470,hearingandVisualDisability:12765,cerebralPalsy:30, multipleDisability:111517,downSyndrome:231907,others: 18329,totalNo: 2963034),
  ];*/


/*  _initData() async {
    Rx.timer(true, Duration(seconds: 2)).listen((status) {
      if (status && widget.disStatus != null && widget.disStatus.male !=null && widget.disStatus.male >0 ) {
        teamsData.clear();
        setState(() {
          teamsData.addAll(widget.disStatus.userEntities);
        });
    }});
  }*/

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
            headingRowColor: MaterialStateProperty.all(Color(0xFF6F72CA)),
            columnSpacing: 25,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Colors.grey,
                  width: 0.5,
                ),
               /* left: BorderSide(
                  color: Colors.grey,
                  width: 0.5,
                ),*/
                bottom: BorderSide(
                  color: Colors.grey,
                  width: 0.5,
                ),
              ),
            ),
            columns: [
              DataColumn(label: Text('অটিজম',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('শারীরিক প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('দীর্ঘস্থায়ী মানসিক অসুস্থতাজানিত প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('দৃষ্টি প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('বাক প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('বুদ্ধি প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('শ্রবণ প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('শ্রবণদৃষ্টি প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('সেরিব্রালপালসি',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('বহুমাত্রিক প্রতিবন্ধিতা',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('ডাউন সিনড্রম',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('অন্যান্য',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
              DataColumn(label: Text('মোট',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold))),
            ],

            rows: [
              ...disStatus.userEntities
                  .map((data) => DataRow(
                cells: [
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text(
                            '${data.autism??0}',
                            style: TextStyle(fontWeight: FontWeight.normal),
                          ))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.physicalDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.longtermmentalillnessDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.visualDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.vocalDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.intellectualDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.hearingDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.hearingandVisualDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.cerebralPalsy??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.multipleDisability??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.downSyndrome??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.others??0}'))),
                  DataCell(
                      Container(
                          alignment: AlignmentDirectional.center,
                          child: Text('${data.totalNo??0}'))),
                ],
              ))
            ]),
      ),
    );
  }
}

