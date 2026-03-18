import 'package:flutter_frontend/api_constants.dart';
import 'package:flutter_frontend/common/colo_extension.dart';
import 'package:flutter_frontend/view/workout_tracker/workout_detail_view.dart';
import 'package:fl_chart/fl_chart.dart';
// Add this at the top with your other imports
import 'package:flutter_frontend/view/workout_tracker/WorkoutLevelView.dart';
import 'package:flutter/material.dart';

import '../../common_widget/round_button.dart';
import '../../common_widget/upcoming_workout_row.dart';
import '../../common_widget/what_train_row.dart';
import 'dart:convert'; // To decode JSON from API
import 'package:http/http.dart' as http; // For API calls

class WorkoutTrackerView extends StatefulWidget {
  final Map<String, dynamic>? userData;
  const WorkoutTrackerView({Key? key, this.userData}) : super(key: key);

  @override
  State<WorkoutTrackerView> createState() => _WorkoutTrackerViewState();
}

class _WorkoutTrackerViewState extends State<WorkoutTrackerView> {
  // Add this below your state variables
  List<String> categoryImages = [
    "assets/img/what_1.png",
    "assets/img/what_2.png",
    "assets/img/what_3.png",
    "assets/img/what_4.png",
  ];

  List latestArr = [
    {
      "image": "assets/img/Workout1.png",
      "title": "Fullbody Workout",
      "time": "Today, 03:00pm"
    },
    {
      "image": "assets/img/Workout2.png",
      "title": "Upperbody Workout",
      "time": "June 05, 02:00pm"
    },
  ];

  List<Map<String, dynamic>> workoutCategories = [];
  bool isLoadingCategories = true;
  @override
  void initState() {
    super.initState();
    fetchWorkoutCategories(); // Call API when screen opens
  }

  Future<void> fetchWorkoutCategories() async {
    setState(() {
      isLoadingCategories = true;
    });

    try {
      final response =
          await http.get(Uri.parse(ApiConstants.workoutCategories));

      if (response.statusCode == 200) {
        List data = json.decode(response.body);

        setState(() {
          workoutCategories =
              data.asMap().entries.map<Map<String, dynamic>>((entry) {
            int idx = entry.key;
            var cat = entry.value;
            return {
              "id": cat['id'],
              "title": cat['name'],
              "image": idx < categoryImages.length
                  ? categoryImages[idx]
                  : "assets/img/what_default.png", // fallback if more categories than images
              "exercises": "0 Exercises",
              "time": "0 mins"
            };
          }).toList();

          isLoadingCategories = false;
        });
      } else {
        print("Failed to load categories: ${response.statusCode}");
        setState(() {
          isLoadingCategories = false;
        });
      }
    } catch (e) {
      print("Error fetching categories: $e");
      setState(() {
        isLoadingCategories = false;
      });
    }
  }

  List whatArr = [
    {
      "image": "assets/img/what_1.png",
      "title": "Fullbody Workout",
      "exercises": "11 Exercises",
      "time": "32mins"
    },
    {
      "image": "assets/img/what_2.png",
      "title": "Lowebody Workout",
      "exercises": "12 Exercises",
      "time": "40mins"
    },
    {
      "image": "assets/img/what_3.png",
      "title": "AB Workout",
      "exercises": "14 Exercises",
      "time": "20mins"
    }
  ];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Container(
      decoration:
          BoxDecoration(gradient: LinearGradient(colors: TColor.primaryG)),
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              centerTitle: true,
              elevation: 0,
              // pinned: true,
              leading: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: TColor.lightGray,
                      borderRadius: BorderRadius.circular(10)),
                  child: Image.asset(
                    "assets/img/black_btn.png",
                    width: 15,
                    height: 15,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              title: Text(
                "Workout Tracker",
                style: TextStyle(
                    color: TColor.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              actions: [
                InkWell(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: TColor.lightGray,
                        borderRadius: BorderRadius.circular(10)),
                    child: Image.asset(
                      "assets/img/more_btn.png",
                      width: 15,
                      height: 15,
                      fit: BoxFit.contain,
                    ),
                  ),
                )
              ],
            ),
            SliverAppBar(
              backgroundColor: Colors.transparent,
              centerTitle: true,
              elevation: 0,
              leadingWidth: 0,
              leading: const SizedBox(),
              expandedHeight: media.width * 0.5,
              flexibleSpace: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                height: media.width * 0.5,
                width: double.maxFinite,
                child: LineChart(
                  LineChartData(
                    lineTouchData: LineTouchData(
                      enabled: true,
                      handleBuiltInTouches: false,
                      touchCallback:
                          (FlTouchEvent event, LineTouchResponse? response) {
                        if (response == null || response.lineBarSpots == null) {
                          return;
                        }
                        // if (event is FlTapUpEvent) {
                        //   final spotIndex =
                        //       response.lineBarSpots!.first.spotIndex;
                        //   showingTooltipOnSpots.clear();
                        //   setState(() {
                        //     showingTooltipOnSpots.add(spotIndex);
                        //   });
                        // }
                      },
                      mouseCursorResolver:
                          (FlTouchEvent event, LineTouchResponse? response) {
                        if (response == null || response.lineBarSpots == null) {
                          return SystemMouseCursors.basic;
                        }
                        return SystemMouseCursors.click;
                      },
                      getTouchedSpotIndicator:
                          (LineChartBarData barData, List<int> spotIndexes) {
                        return spotIndexes.map((index) {
                          return TouchedSpotIndicatorData(
                            FlLine(
                              color: Colors.transparent,
                            ),
                            FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) =>
                                  FlDotCirclePainter(
                                radius: 3,
                                color: Colors.white,
                                strokeWidth: 3,
                                strokeColor: TColor.secondaryColor1,
                              ),
                            ),
                          );
                        }).toList();
                      },
                      touchTooltipData: LineTouchTooltipData(
                        tooltipBgColor: TColor.secondaryColor1,
                        tooltipRoundedRadius: 20,
                        getTooltipItems: (List<LineBarSpot> lineBarsSpot) {
                          return lineBarsSpot.map((lineBarSpot) {
                            return LineTooltipItem(
                              "${lineBarSpot.x.toInt()} mins ago",
                              const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }).toList();
                        },
                      ),
                    ),
                    lineBarsData: lineBarsData1,
                    minY: -0.5,
                    maxY: 110,
                    titlesData: FlTitlesData(
                        show: true,
                        leftTitles: AxisTitles(),
                        topTitles: AxisTitles(),
                        bottomTitles: AxisTitles(
                          sideTitles: bottomTitles,
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: rightTitles,
                        )),
                    gridData: FlGridData(
                      show: true,
                      drawHorizontalLine: true,
                      horizontalInterval: 25,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: TColor.white.withOpacity(0.15),
                          strokeWidth: 2,
                        );
                      },
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
              color: TColor.white,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25), topRight: Radius.circular(25))),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    width: 50,
                    height: 4,
                    decoration: BoxDecoration(
                        color: TColor.gray.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(3)),
                  ),
                  SizedBox(
                    height: media.width * 0.05,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 15),
                    decoration: BoxDecoration(
                      color: TColor.primaryColor2.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Daily Workout Schedule",
                          style: TextStyle(
                              color: TColor.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          width: 70,
                          height: 25,
                          child: RoundButton(
                            title: "Check",
                            type: RoundButtonType.bgGradient,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) =>
                              //         const ActivityTrackerView(),
                              //   ),
                              // );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: media.width * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Upcoming Workout",
                        style: TextStyle(
                            color: TColor.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "See More",
                          style: TextStyle(
                              color: TColor.gray,
                              fontSize: 14,
                              fontWeight: FontWeight.w700),
                        ),
                      )
                    ],
                  ),
                  ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: latestArr.length,
                      itemBuilder: (context, index) {
                        var wObj = latestArr[index] as Map? ?? {};
                        return UpcomingWorkoutRow(wObj: wObj);
                      }),
                  SizedBox(
                    height: media.width * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "What Do You Want to Train",
                        style: TextStyle(
                            color: TColor.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  isLoadingCategories
                      ? const Center(child: CircularProgressIndicator())
                      : isLoadingCategories
                          ? const Center(child: CircularProgressIndicator())
                          : ListView.builder(
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: workoutCategories.length,
                              itemBuilder: (context, index) {
                                var wObj = workoutCategories[index];
                                // Navigate to workout level view
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            WorkoutLevelView(category: wObj),
                                      ),
                                    );
                                  },
                                  child: WhatTrainRow(wObj: wObj),
                                );
                              },
                            ),
                  SizedBox(
                    height: media.width * 0.1,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  LineTouchData get lineTouchData1 => LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: Colors.blueGrey.withOpacity(0.8),
        ),
      );

  List<LineChartBarData> get lineBarsData1 => [
        lineChartBarData1_1,
        lineChartBarData1_2,
      ];

  LineChartBarData get lineChartBarData1_1 => LineChartBarData(
        isCurved: true,
        color: TColor.white,
        barWidth: 4,
        isStrokeCapRound: true,
        dotData: FlDotData(show: false),
        belowBarData: BarAreaData(show: false),
        spots: const [
          FlSpot(1, 35),
          FlSpot(2, 70),
          FlSpot(3, 40),
          FlSpot(4, 80),
          FlSpot(5, 25),
          FlSpot(6, 70),
          FlSpot(7, 35),
        ],
      );

  LineChartBarData get lineChartBarData1_2 => LineChartBarData(
        isCurved: true,
        color: TColor.white.withOpacity(0.5),
        barWidth: 2,
        isStrokeCapRound: true,
        dotData: FlDotData(show: false),
        belowBarData: BarAreaData(
          show: false,
        ),
        spots: const [
          FlSpot(1, 80),
          FlSpot(2, 50),
          FlSpot(3, 90),
          FlSpot(4, 40),
          FlSpot(5, 80),
          FlSpot(6, 35),
          FlSpot(7, 60),
        ],
      );

  SideTitles get rightTitles => SideTitles(
        getTitlesWidget: rightTitleWidgets,
        showTitles: true,
        interval: 20,
        reservedSize: 40,
      );

  Widget rightTitleWidgets(double value, TitleMeta meta) {
    String text;
    switch (value.toInt()) {
      case 0:
        text = '0%';
        break;
      case 20:
        text = '20%';
        break;
      case 40:
        text = '40%';
        break;
      case 60:
        text = '60%';
        break;
      case 80:
        text = '80%';
        break;
      case 100:
        text = '100%';
        break;
      default:
        return Container();
    }

    return Text(text,
        style: TextStyle(
          color: TColor.white,
          fontSize: 12,
        ),
        textAlign: TextAlign.center);
  }

  SideTitles get bottomTitles => SideTitles(
        showTitles: true,
        reservedSize: 32,
        interval: 1,
        getTitlesWidget: bottomTitleWidgets,
      );

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    var style = TextStyle(
      color: TColor.white,
      fontSize: 12,
    );
    Widget text;
    switch (value.toInt()) {
      case 1:
        text = Text('Sun', style: style);
        break;
      case 2:
        text = Text('Mon', style: style);
        break;
      case 3:
        text = Text('Tue', style: style);
        break;
      case 4:
        text = Text('Wed', style: style);
        break;
      case 5:
        text = Text('Thu', style: style);
        break;
      case 6:
        text = Text('Fri', style: style);
        break;
      case 7:
        text = Text('Sat', style: style);
        break;
      default:
        text = const Text('');
        break;
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: text,
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// import 'package:flutter_frontend/common/colo_extension.dart';
// import 'package:flutter_frontend/view/workout_tracker/workout_detail_view.dart';
// import '../../common_widget/round_button.dart';
// import '../../common_widget/upcoming_workout_row.dart';
// import '../../common_widget/what_train_row.dart';

// class WorkoutTrackerView extends StatefulWidget {
//   final Map<String, dynamic>? userData;

//   const WorkoutTrackerView({Key? key, this.userData}) : super(key: key);

//   @override
//   State<WorkoutTrackerView> createState() => _WorkoutTrackerViewState();
// }

// class _WorkoutTrackerViewState extends State<WorkoutTrackerView> {
//   List latestArr = [
//     {
//       "image": "assets/img/Workout1.png",
//       "title": "Fullbody Workout",
//       "time": "Today, 03:00pm"
//     },
//     {
//       "image": "assets/img/Workout2.png",
//       "title": "Upperbody Workout",
//       "time": "June 05, 02:00pm"
//     },
//   ];

//   List whatArr = [
//     {
//       "image": "assets/img/what_1.png",
//       "title": "Fullbody Workout",
//       "exercises": "11 Exercises",
//       "time": "32mins"
//     },
//     {
//       "image": "assets/img/what_2.png",
//       "title": "Lowebody Workout",
//       "exercises": "12 Exercises",
//       "time": "40mins"
//     },
//     {
//       "image": "assets/img/what_3.png",
//       "title": "AB Workout",
//       "exercises": "14 Exercises",
//       "time": "20mins"
//     }
//   ];

//   @override
//   Widget build(BuildContext context) {
//     var media = MediaQuery.of(context).size;

//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: TColor.primaryG),
//       ),
//       child: NestedScrollView(
//         headerSliverBuilder: (context, innerBoxIsScrolled) {
//           return [
//             /// TOP APP BAR
//             SliverAppBar(
//               backgroundColor: Colors.transparent,
//               centerTitle: true,
//               elevation: 0,
//               leading: InkWell(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   margin: const EdgeInsets.all(8),
//                   height: 40,
//                   width: 40,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                     color: TColor.lightGray,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Image.asset(
//                     "assets/img/black_btn.png",
//                     width: 15,
//                     height: 15,
//                   ),
//                 ),
//               ),
//               title: Text(
//                 "Workout Tracker",
//                 style: TextStyle(
//                   color: TColor.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               actions: [
//                 InkWell(
//                   onTap: () {},
//                   child: Container(
//                     margin: const EdgeInsets.all(8),
//                     height: 40,
//                     width: 40,
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: TColor.lightGray,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Image.asset(
//                       "assets/img/more_btn.png",
//                       width: 15,
//                       height: 15,
//                     ),
//                   ),
//                 )
//               ],
//             ),

//             /// CHART APP BAR
//             SliverAppBar(
//               backgroundColor: Colors.transparent,
//               centerTitle: true,
//               elevation: 0,
//               leading: const SizedBox(),
//               leadingWidth: 0,
//               expandedHeight: media.width * 0.5,
//               flexibleSpace: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: LineChart(
//                   LineChartData(
//                     lineTouchData: LineTouchData(
//                       enabled: true,
//                       handleBuiltInTouches: false,
//                       mouseCursorResolver: (event, response) =>
//                           response == null || response.lineBarSpots == null
//                               ? SystemMouseCursors.basic
//                               : SystemMouseCursors.click,
//                       getTouchedSpotIndicator:
//                           (LineChartBarData barData, List<int> spotIndexes) {
//                         return spotIndexes.map((index) {
//                           return TouchedSpotIndicatorData(
//                             FlLine(color: Colors.transparent),
//                             FlDotData(
//                               show: true,
//                               getDotPainter:
//                                   (spot, percent, barData, index) =>
//                                       FlDotCirclePainter(
//                                 radius: 3,
//                                 color: Colors.white,
//                                 strokeWidth: 3,
//                                 strokeColor: TColor.secondaryColor1,
//                               ),
//                             ),
//                           );
//                         }).toList();
//                       },
//                       touchTooltipData: LineTouchTooltipData(
//                         tooltipBgColor: TColor.secondaryColor1,
//                         tooltipRoundedRadius: 20,
//                         getTooltipItems: (spots) {
//                           return spots.map((s) {
//                             return LineTooltipItem(
//                               "${s.x.toInt()} mins ago",
//                               const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             );
//                           }).toList();
//                         },
//                       ),
//                     ),
//                     lineBarsData: lineBarsData1,
//                     minY: -0.5,
//                     maxY: 110,
//                     titlesData: FlTitlesData(
//                       leftTitles: AxisTitles(),
//                       topTitles: AxisTitles(),
//                       bottomTitles: AxisTitles(sideTitles: bottomTitles),
//                       rightTitles: AxisTitles(sideTitles: rightTitles),
//                     ),
//                     gridData: FlGridData(
//                       show: true,
//                       drawHorizontalLine: true,
//                       horizontalInterval: 25,
//                       drawVerticalLine: false,
//                       getDrawingHorizontalLine: (value) => FlLine(
//                         color: TColor.white.withOpacity(0.15),
//                         strokeWidth: 2,
//                       ),
//                     ),
//                     borderData: FlBorderData(
//                       show: true,
//                       border: Border.all(color: Colors.transparent),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ];
//         },

//         /// BODY
//         body: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           decoration: BoxDecoration(
//             color: TColor.white,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(25),
//               topRight: Radius.circular(25),
//             ),
//           ),
//           child: Scaffold(
//             backgroundColor: Colors.transparent,
//             body: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10),

//                   /// DRAG HANDLE
//                   Container(
//                     width: 50,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: TColor.gray.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(3),
//                     ),
//                   ),

//                   SizedBox(height: media.width * 0.05),

//                   /// DAILY SCHEDULE
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 15, horizontal: 15),
//                     decoration: BoxDecoration(
//                       color: TColor.primaryColor2.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Daily Workout Schedule",
//                           style: TextStyle(
//                             color: TColor.black,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                         SizedBox(
//                           width: 70,
//                           height: 25,
//                           child: RoundButton(
//                             title: "Check",
//                             type: RoundButtonType.bgGradient,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w400,
//                             onPressed: () {},
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   SizedBox(height: media.width * 0.05),

//                   /// UPCOMING
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Upcoming Workout",
//                         style: TextStyle(
//                           color: TColor.black,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                       TextButton(
//                         onPressed: () {},
//                         child: Text(
//                           "See More",
//                           style: TextStyle(
//                             color: TColor.gray,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),

//                   ListView.builder(
//                     padding: EdgeInsets.zero,
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: latestArr.length,
//                     itemBuilder: (context, index) {
//                       var wObj = latestArr[index] as Map? ?? {};
//                       return UpcomingWorkoutRow(wObj: wObj);
//                     },
//                   ),

//                   SizedBox(height: media.width * 0.05),

//                   /// WHAT TRAIN
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "What Do You Want to Train",
//                         style: TextStyle(
//                           color: TColor.black,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ],
//                   ),

//                   ListView.builder(
//                     padding: EdgeInsets.zero,
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: whatArr.length,
//                     itemBuilder: (context, index) {
//                       var wObj = whatArr[index] as Map? ?? {};
//                       return InkWell(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   WorkoutDetailView(dObj: wObj),
//                             ),
//                           );
//                         },
//                         child: WhatTrainRow(wObj: wObj),
//                       );
//                     },
//                   ),

//                   SizedBox(height: media.width * 0.1),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   /// CHART DATA
//   List<LineChartBarData> get lineBarsData1 => [
//         lineChartBarData1_1,
//         lineChartBarData1_2,
//       ];

//   LineChartBarData get lineChartBarData1_1 => LineChartBarData(
//         isCurved: true,
//         color: TColor.white,
//         barWidth: 4,
//         isStrokeCapRound: true,
//         dotData: FlDotData(show: false),
//         spots: const [
//           FlSpot(1, 35),
//           FlSpot(2, 70),
//           FlSpot(3, 40),
//           FlSpot(4, 80),
//           FlSpot(5, 25),
//           FlSpot(6, 70),
//           FlSpot(7, 35),
//         ],
//       );

//   LineChartBarData get lineChartBarData1_2 => LineChartBarData(
//         isCurved: true,
//         color: TColor.white.withOpacity(0.5),
//         barWidth: 2,
//         isStrokeCapRound: true,
//         dotData: FlDotData(show: false),
//         spots: const [
//           FlSpot(1, 80),
//           FlSpot(2, 50),
//           FlSpot(3, 90),
//           FlSpot(4, 40),
//           FlSpot(5, 80),
//           FlSpot(6, 35),
//           FlSpot(7, 60),
//         ],
//       );

//   /// AXIS TITLES
//   SideTitles get rightTitles => SideTitles(
//         showTitles: true,
//         interval: 20,
//         reservedSize: 40,
//         getTitlesWidget: rightTitleWidgets,
//       );

//   Widget rightTitleWidgets(double value, TitleMeta meta) {
//     String text;
//     switch (value.toInt()) {
//       case 0:
//         text = '0%';
//         break;
//       case 20:
//         text = '20%';
//         break;
//       case 40:
//         text = '40%';
//         break;
//       case 60:
//         text = '60%';
//         break;
//       case 80:
//         text = '80%';
//         break;
//       case 100:
//         text = '100%';
//         break;
//       default:
//         return Container();
//     }

//     return Text(
//       text,
//       style: TextStyle(color: TColor.white, fontSize: 12),
//       textAlign: TextAlign.center,
//     );
//   }

//   SideTitles get bottomTitles => SideTitles(
//         showTitles: true,
//         reservedSize: 32,
//         interval: 1,
//         getTitlesWidget: bottomTitleWidgets,
//       );

//   Widget bottomTitleWidgets(double value, TitleMeta meta) {
//     var style = TextStyle(color: TColor.white, fontSize: 12);
//     Widget text;

//     switch (value.toInt()) {
//       case 1:
//         text = Text('Sun', style: style);
//         break;
//       case 2:
//         text = Text('Mon', style: style);
//         break;
//       case 3:
//         text = Text('Tue', style: style);
//         break;
//       case 4:
//         text = Text('Wed', style: style);
//         break;
//       case 5:
//         text = Text('Thu', style: style);
//         break;
//       case 6:
//         text = Text('Fri', style: style);
//         break;
//       case 7:
//         text = Text('Sat', style: style);
//         break;
//       default:
//         text = const Text('');
//     }

//     return SideTitleWidget(
//       axisSide: meta.axisSide,
//       space: 10,
//       child: text,
//     );
//   }
// }