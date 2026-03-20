// import 'package:flutter_frontend/common/colo_extension.dart';
// import 'package:flutter_frontend/common_widget/icon_title_next_row.dart';
// import 'package:flutter_frontend/common_widget/round_button.dart';
// import 'package:flutter_frontend/view/workout_tracker/exercises_step_details.dart';
// import 'package:flutter_frontend/view/workout_tracker/workout_schedule_view.dart';
// import 'package:flutter/material.dart';

// import '../../common_widget/exercises_set_section.dart';

// class WorkoutDetailView extends StatefulWidget {
//   final Map dObj;
//   const WorkoutDetailView({super.key, required this.dObj});

//   @override
//   State<WorkoutDetailView> createState() => _WorkoutDetailViewState();
// }

// class _WorkoutDetailViewState extends State<WorkoutDetailView> {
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

//   List youArr = [
//     {"image": "assets/img/barbell.png", "title": "Barbell"},
//     {"image": "assets/img/skipping_rope.png", "title": "Skipping Rope"},
//     {"image": "assets/img/bottle.png", "title": "Bottle 1 Liters"},
//   ];

//   List exercisesArr = [
//     {
//       "name": "Set 1",
//       "set": [
//         {"image": "assets/img/img_1.png", "title": "Warm Up", "value": "05:00"},
//         {
//           "image": "assets/img/img_2.png",
//           "title": "Jumping Jack",
//           "value": "12x"
//         },
//         {"image": "assets/img/img_1.png", "title": "Skipping", "value": "15x"},
//         {"image": "assets/img/img_2.png", "title": "Squats", "value": "20x"},
//         {
//           "image": "assets/img/img_1.png",
//           "title": "Arm Raises",
//           "value": "00:53"
//         },
//         {
//           "image": "assets/img/img_2.png",
//           "title": "Rest and Drink",
//           "value": "02:00"
//         },
//       ],
//     },
//     {
//       "name": "Set 2",
//       "set": [
//         {"image": "assets/img/img_1.png", "title": "Warm Up", "value": "05:00"},
//         {
//           "image": "assets/img/img_2.png",
//           "title": "Jumping Jack",
//           "value": "12x"
//         },
//         {"image": "assets/img/img_1.png", "title": "Skipping", "value": "15x"},
//         {"image": "assets/img/img_2.png", "title": "Squats", "value": "20x"},
//         {
//           "image": "assets/img/img_1.png",
//           "title": "Arm Raises",
//           "value": "00:53"
//         },
//         {
//           "image": "assets/img/img_2.png",
//           "title": "Rest and Drink",
//           "value": "02:00"
//         },
//       ],
//     }
//   ];

//   @override
//   Widget build(BuildContext context) {
//     var media = MediaQuery.of(context).size;
//     return Container(
//       decoration:
//           BoxDecoration(gradient: LinearGradient(colors: TColor.primaryG)),
//       child: NestedScrollView(
//         headerSliverBuilder: (context, innerBoxIsScrolled) {
//           return [
//             SliverAppBar(
//               backgroundColor: Colors.transparent,
//               centerTitle: true,
//               elevation: 0,
//               leading: InkWell(
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.all(8),
//                   height: 40,
//                   width: 40,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                       color: TColor.lightGray,
//                       borderRadius: BorderRadius.circular(10)),
//                   child: Image.asset(
//                     "assets/img/black_btn.png",
//                     width: 15,
//                     height: 15,
//                     fit: BoxFit.contain,
//                   ),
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
//                         color: TColor.lightGray,
//                         borderRadius: BorderRadius.circular(10)),
//                     child: Image.asset(
//                       "assets/img/more_btn.png",
//                       width: 15,
//                       height: 15,
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//             SliverAppBar(
//               backgroundColor: Colors.transparent,
//               centerTitle: true,
//               elevation: 0,
//               leadingWidth: 0,
//               leading: Container(),
//               expandedHeight: media.width * 0.5,
//               flexibleSpace: Align(
//                 alignment: Alignment.center,
//                 child: Image.asset(
//                   "assets/img/detail_top.png",
//                   width: media.width * 0.75,
//                   height: media.width * 0.8,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//           ];
//         },
//         body: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 15),
//           decoration: BoxDecoration(
//               color: TColor.white,
//               borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(25), topRight: Radius.circular(25))),
//           child: Scaffold(
//             backgroundColor: Colors.transparent,
//             body: Stack(
//               children: [
//                 SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       Container(
//                         width: 50,
//                         height: 4,
//                         decoration: BoxDecoration(
//                             color: TColor.gray.withOpacity(0.3),
//                             borderRadius: BorderRadius.circular(3)),
//                       ),
//                       SizedBox(
//                         height: media.width * 0.05,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   widget.dObj["title"].toString(),
//                                   style: TextStyle(
//                                       color: TColor.black,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w700),
//                                 ),
//                                 Text(
//                                   "${widget.dObj["exercises"].toString()} | ${widget.dObj["time"].toString()} | 320 Calories Burn",
//                                   style: TextStyle(
//                                       color: TColor.gray, fontSize: 12),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () {},
//                             child: Image.asset(
//                               "assets/img/fav.png",
//                               width: 15,
//                               height: 15,
//                               fit: BoxFit.contain,
//                             ),
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: media.width * 0.05,
//                       ),
//                       IconTitleNextRow(
//                           icon: "assets/img/time.png",
//                           title: "Schedule Workout",
//                           time: "5/27, 09:00 AM",
//                           color: TColor.primaryColor2.withOpacity(0.3),
//                           onPressed: () {

//                               Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutScheduleView() )  );
//                           }),
//                       SizedBox(
//                         height: media.width * 0.02,
//                       ),
//                       IconTitleNextRow(
//                           icon: "assets/img/difficulity.png",
//                           title: "Difficulity",
//                           time: "Beginner",
//                           color: TColor.secondaryColor2.withOpacity(0.3),
//                           onPressed: () {}),
//                       SizedBox(
//                         height: media.width * 0.05,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "You'll Need",
//                             style: TextStyle(
//                                 color: TColor.black,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w700),
//                           ),
//                           TextButton(
//                             onPressed: () {},
//                             child: Text(
//                               "${youArr.length} Items",
//                               style:
//                                   TextStyle(color: TColor.gray, fontSize: 12),
//                             ),
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: media.width * 0.5,
//                         child: ListView.builder(
//                             padding: EdgeInsets.zero,
//                             scrollDirection: Axis.horizontal,
//                             shrinkWrap: true,
//                             itemCount: youArr.length,
//                             itemBuilder: (context, index) {
//                               var yObj = youArr[index] as Map? ?? {};
//                               return Container(
//                                   margin: const EdgeInsets.all(8),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Container(
//                                         height: media.width * 0.35,
//                                         width: media.width * 0.35,
//                                         decoration: BoxDecoration(
//                                             color: TColor.lightGray,
//                                             borderRadius:
//                                                 BorderRadius.circular(15)),
//                                         alignment: Alignment.center,
//                                         child: Image.asset(
//                                           yObj["image"].toString(),
//                                           width: media.width * 0.2,
//                                           height: media.width * 0.2,
//                                           fit: BoxFit.contain,
//                                         ),
//                                       ),
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Text(
//                                           yObj["title"].toString(),
//                                           style: TextStyle(
//                                               color: TColor.black,
//                                               fontSize: 12),
//                                         ),
//                                       )
//                                     ],
//                                   ));
//                             }),
//                       ),
//                       SizedBox(
//                         height: media.width * 0.05,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "Exercises",
//                             style: TextStyle(
//                                 color: TColor.black,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w700),
//                           ),
//                           TextButton(
//                             onPressed: () {},
//                             child: Text(
//                               "${youArr.length} Sets",
//                               style:
//                                   TextStyle(color: TColor.gray, fontSize: 12),
//                             ),
//                           )
//                         ],
//                       ),
//                       ListView.builder(
//                           padding: EdgeInsets.zero,
//                           physics: const NeverScrollableScrollPhysics(),
//                           shrinkWrap: true,
//                           itemCount: exercisesArr.length,
//                           itemBuilder: (context, index) {
//                             var sObj = exercisesArr[index] as Map? ?? {};
//                             return ExercisesSetSection(
//                               sObj: sObj,
//                               onPressed: (obj) {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => ExercisesStepDetails(
//                                       eObj: obj,
//                                     ),
//                                   ),
//                                 );
//                               },
//                             );
//                           }),
//                       SizedBox(
//                         height: media.width * 0.1,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SafeArea(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.max,
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       RoundButton(title: "Start Workout", onPressed: () {})
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../api_constants.dart';
import '../../common/colo_extension.dart';
import '../../common_widget/icon_title_next_row.dart';
import '../../common_widget/round_button.dart';
import 'exercises_step_details.dart';
import 'workout_schedule_view.dart';

class WorkoutDetailView extends StatefulWidget {
  final Map dObj;
  const WorkoutDetailView({super.key, required this.dObj});

  @override
  State<WorkoutDetailView> createState() => _WorkoutDetailViewState();
}

class _WorkoutDetailViewState extends State<WorkoutDetailView> {

  List exercises = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchExercises();
  }

  // ✅ FETCH FROM BACKEND (SAFE)
  Future<void> fetchExercises() async {
    try {
      final workoutId = widget.dObj["id"];

      if (workoutId == null) {
        print("Workout ID is NULL ❌");
        setState(() => isLoading = false);
        return;
      }

      final response = await http.get(
        Uri.parse(ApiConstants.getExercises(workoutId)),
      );

      if (response.statusCode == 200) {
        setState(() {
          exercises = json.decode(response.body) ?? [];
          isLoading = false;
        });
      } else {
        print("Error: ${response.statusCode}");
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("API Error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Container(
      decoration:
          BoxDecoration(gradient: LinearGradient(colors: TColor.primaryG)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [

            // 🔥 HEADER
            Container(
              padding: const EdgeInsets.only(top: 50, left: 15, right: 15),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.dObj["title"]?.toString() ?? "Workout",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 BODY
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 🔥 SCHEDULE
                    IconTitleNextRow(
                      icon: "assets/img/time.png",
                      title: "Schedule Workout",
                      time: "Pick Time",
                      color: TColor.primaryColor2.withOpacity(0.3),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const WorkoutScheduleView()),
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    // 🔥 TITLE
                    Text(
                      "Exercises",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: TColor.black),
                    ),

                    const SizedBox(height: 10),

                    // 🔥 LOADING
                    if (isLoading)
                      const Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      ),

                    // 🔥 EMPTY STATE
                    if (!isLoading && exercises.isEmpty)
                      const Expanded(
                        child: Center(child: Text("No exercises found")),
                      ),

                    // 🔥 LIST
                    if (!isLoading && exercises.isNotEmpty)
                      Expanded(
                        child: ListView.builder(
                          itemCount: exercises.length,
                          itemBuilder: (context, index) {
                            var ex = exercises[index];

                            // ✅ SAFE DATA EXTRACTION
                            String name =
                                ex["name"]?.toString() ?? "No Name";

                            int reps = ex["repetitions"] ?? 0;
                            int sets = ex["sets"] ?? 0;
                            int duration = ex["duration_seconds"] ?? 0;

                            // ✅ SMART DISPLAY
                            String valueText = "";
                            if (reps > 0) {
                              valueText = "$reps reps";
                            } else if (duration > 0) {
                              valueText = "$duration sec";
                            } else {
                              valueText = "No data";
                            }

                            return Card(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15)),
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(15),

                                // 🔥 NAME
                                title: Text(
                                  name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),

                                // 🔥 DETAILS
                                subtitle: Text(
                                  "$valueText • ${sets > 0 ? "$sets sets" : ""}",
                                ),

                                // 🔥 ICON
                                trailing: const Icon(Icons.arrow_forward_ios),

                                // 🔥 NAVIGATION
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ExercisesStepDetails(eObj: ex),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),

                    const SizedBox(height: 10),

                    // 🔥 START BUTTON
                    RoundButton(
                      title: "Start Workout",
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}