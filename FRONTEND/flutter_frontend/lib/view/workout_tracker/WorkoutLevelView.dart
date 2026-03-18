import 'package:flutter/material.dart';
import '../../api_constants.dart';
import '../../common/colo_extension.dart';
import 'workout_detail_view.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class WorkoutLevelView extends StatefulWidget {
  final Map<String, dynamic> category;

  const WorkoutLevelView({Key? key, required this.category}) : super(key: key);

  @override
  State<WorkoutLevelView> createState() => _WorkoutLevelViewState();
}

class _WorkoutLevelViewState extends State<WorkoutLevelView> {
  bool isLoading = true;
  List workouts = [];

  @override
  void initState() {
    super.initState();
    fetchWorkouts();
  }

  Future<void> fetchWorkouts() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse(ApiConstants.getWorkouts(widget.category['id'])),
      );

      if (response.statusCode == 200) {
        List data = json.decode(response.body);

        setState(() {
          workouts = data;
          isLoading = false;
        });
      } else {
        print("Failed to load workouts: ${response.statusCode}");
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error fetching workouts: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  // Group workouts by difficulty
  Map<String, List> get workoutsByDifficulty {
    Map<String, List> map = {
      "Beginner": [],
      "Intermediate": [],
      "Advanced": [],
    };

    for (var workout in workouts) {
      if (map.containsKey(workout['difficulty'])) {
        map[workout['difficulty']]!.add(workout);
      }
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category['title']),
        backgroundColor: TColor.primaryColor1,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: workoutsByDifficulty.entries.map((entry) {
                  String level = entry.key;
                  List levelWorkouts = entry.value;

                  if (levelWorkouts.isEmpty) return const SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        level,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: TColor.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        children: levelWorkouts.map<Widget>((workout) {
                          return InkWell(
                            onTap: () {
                              // Navigate to workout detail (exercises)
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WorkoutDetailView(dObj: workout),
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: TColor.primaryColor2.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    workout['name'],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: TColor.black,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18,
                                    color: TColor.gray,
                                  )
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                    ],
                  );
                }).toList(),
              ),
            ),
    );
  }
}