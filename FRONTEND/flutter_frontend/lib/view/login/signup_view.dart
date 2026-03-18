// // =============================
// // 📦 IMPORTS / DEPENDENCIES
// // =============================
// import 'dart:io';
// import 'dart:io';

// import 'package:flutter_frontend/common/colo_extension.dart';
// import 'package:flutter_frontend/common_widget/round_button.dart';
// import 'package:flutter_frontend/common_widget/round_textfield.dart';
// import 'package:flutter_frontend/view/login/complete_profile_view.dart';
// import 'package:flutter_frontend/view/login/login_view.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:flutter_frontend/api_constants.dart';


// // =============================
// // 🧾 SIGNUP SCREEN WIDGET
// // Root UI container for signup page
// // =============================
// class SignUpView extends StatefulWidget {
//   const SignUpView({super.key});

//   @override
//   State<SignUpView> createState() => _SignUpViewState();
// }


// // =============================
// // 🌐 API CALL: CREATE USER ACCOUNT
// // Sends signup data to backend
// // Handles success & error response
// // =============================
// void _handleSignup(
//     BuildContext context,
//     String firstname,
//     String lastname,
//     String email,
//     String password,
//     String gender,
//     String weight,
//     String height_cm) async {
//   try {
//     final response = await http.post(
//       Uri.parse(ApiConstants.createUser),
//       body: {
//         'UserFirstName': firstname,
//         'UserLastName': lastname,
//         'UserEmail': email,
//         'UserPassword': password,
//         'UserGender': gender,
//         'UserWeight': weight,
//         'UserHeight': height_cm
//       },
//     );
//     print(response.body);

//     if (response.statusCode == 200) {
//       // ✅ SUCCESS: USER CREATED
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('User Created Successfully')),
//       );

//       // ➡️ NAVIGATE TO LOGIN WITH USER DATA
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//             builder: (context) => LoginView(
//                   userDataFromSignup: {
//                     'firstname': firstname,
//                     'lastname': lastname,
//                     'email': email,
//                     'gender': gender,
//                     'weight': weight,
//                     'height': height_cm
//                   },
//                 )),
//       );
//     } else {
//       // ❌ BACKEND ERROR RESPONSE
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text('Error: ${json.decode(response.body)['message']}')),
//       );
//     }
//   } catch (e) {
//     // ❌ NETWORK / UNKNOWN ERROR
//     print("Error: ${e.toString()}");
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("$e")),
//     );
//   }
// }


// // =============================
// // 🎯 STATE: SIGNUP VIEW STATE
// // Manages form input & UI state
// // =============================
// class _SignUpViewState extends State<SignUpView> {

//   // =============================
//   // 📅 DATE PICKER HANDLER
//   // Opens calendar & updates DOB field
//   // =============================
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       setState(() {
//         _dateController.text = "${picked.year}-${picked.month}-${picked.day}";
//       });
//     }
//   }

//   // =============================
//   // ✅ TERMS & CONDITIONS CHECKBOX STATE
//   // =============================
//   bool isCheck = false;

//   // =============================
//   // 📝 FORM INPUT CONTROLLERS
//   // Stores user input values
//   // =============================
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _genderController = TextEditingController();
//   final TextEditingController _weightController = TextEditingController();
//   final TextEditingController _heighttController = TextEditingController();
//   final TextEditingController _dateController = TextEditingController();
  


//   // =============================
//   // 🖼️ UI BUILD METHOD
//   // Constructs signup screen layout
//   // =============================
//   @override
//   Widget build(BuildContext context) {
//     var media = MediaQuery.of(context).size;

//     return Scaffold(
//         backgroundColor: TColor.white,
//         body: SingleChildScrollView(
//             child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),

//             // =============================
//             // 📐 MAIN COLUMN LAYOUT
//             // =============================
//             child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [

//                   // =============================
//                   // 🧾 HEADER TEXT
//                   // =============================
//                   Text(
//                     "Hey there,",
//                     style: TextStyle(color: TColor.gray, fontSize: 16),
//                   ),
//                   Text(
//                     "Create an Account",
//                     style: TextStyle(
//                         color: TColor.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.w700),
//                   ),

//                   SizedBox(height: media.width * 0.05),

//                   // =============================
//                   // 👤 FIRST NAME INPUT
//                   // =============================
//                   RoundTextField(
//                     hitText: "First Name",
//                     icon: "assets/img/user_text.png",
//                     controller: _firstNameController,
//                   ),

//                   SizedBox(height: media.width * 0.04),

//                   // =============================
//                   // 👤 LAST NAME INPUT
//                   // =============================
//                   RoundTextField(
//                     hitText: "Last Name",
//                     icon: "assets/img/user_text.png",
//                     controller: _lastNameController,
//                   ),

//                   SizedBox(height: media.width * 0.04),

//                   // =============================
//                   // 📧 EMAIL INPUT
//                   // =============================
//                   RoundTextField(
//                     hitText: "Email",
//                     icon: "assets/img/email.png",
//                     keyboardType: TextInputType.emailAddress,
//                     controller: _emailController,
//                   ),

//                   SizedBox(height: media.width * 0.04),

//                   // =============================
//                   // 🔒 PASSWORD INPUT
//                   // =============================
//                   RoundTextField(
//                     hitText: "Password",
//                     icon: "assets/img/lock.png",
//                     obscureText: true,
//                     controller: _passwordController,
//                     rightIcon: TextButton(
//                         onPressed: () {},
//                         child: Container(
//                             alignment: Alignment.center,
//                             width: 20,
//                             height: 20,
//                             child: Image.asset(
//                               "assets/img/show_password.png",
//                               width: 20,
//                               height: 20,
//                               fit: BoxFit.contain,
//                               color: TColor.gray,
//                             ))),
//                   ),

//                   SizedBox(height: media.width * 0.04),

//                   // =============================
//                   // 🧬 GENDER DROPDOWN
//                   // =============================
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 6.0),
//                     child: Column(
//                       children: [

//                         // Gender selector container
//                         Container(
//                           decoration: BoxDecoration(
//                               color: TColor.lightGray,
//                               borderRadius: BorderRadius.circular(15)),
//                           child: Row(
//                             children: [
//                               Container(
//                                   alignment: Alignment.center,
//                                   width: 50,
//                                   height: 50,
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 15),
//                                   child: Image.asset(
//                                     "assets/img/gender.png",
//                                     width: 20,
//                                     height: 20,
//                                     fit: BoxFit.contain,
//                                     color: TColor.gray,
//                                   )),
//                               Expanded(
//                                 child: DropdownButtonHideUnderline(
//                                   child: DropdownButton(
//                                     value: _genderController.text.isEmpty
//                                         ? null
//                                         : _genderController.text,
//                                     items: ["Male", "Female"]
//                                         .map((name) => DropdownMenuItem<String>(
//                                               value: name,
//                                               child: Text(
//                                                 name,
//                                                 style: TextStyle(
//                                                     color: TColor.gray,
//                                                     fontSize: 14),
//                                               ),
//                                             ))
//                                         .toList(),
//                                     onChanged: (value) {
//                                       if (value != null) {
//                                         setState(() {
//                                           _genderController.text = value;
//                                         });
//                                       }
//                                     },
//                                     isExpanded: true,
//                                     hint: Text(
//                                       "Choose Gender",
//                                       style: TextStyle(
//                                           color: TColor.gray, fontSize: 12),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8)
//                             ],
//                           ),
//                         ),

//                         SizedBox(height: media.width * 0.04),

//                         // =============================
//                         // ⚖️ WEIGHT INPUT ROW
//                         // =============================
//                         Row(
//                           children: [
//                             Expanded(
//                               child: RoundTextField(
//                                 controller: _weightController,
//                                 hitText: "Your Weight",
//                                 icon: "assets/img/weight.png",
//                                 keyboardType: TextInputType.number,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(
//                               width: 50,
//                               height: 50,
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: TColor.secondaryG,
//                                 ),
//                                 borderRadius: BorderRadius.circular(15),
//                               ),
//                               child: Text(
//                                 "KG",
//                                 style: TextStyle(
//                                     color: TColor.white, fontSize: 12),
//                               ),
//                             )
//                           ],
//                         ),

//                         SizedBox(height: media.width * 0.04),

//                         // =============================
//                         // 📏 HEIGHT INPUT ROW
//                         // =============================
//                         Row(
//                           children: [
//                             Expanded(
//                               child: RoundTextField(
//                                 controller: _heighttController,
//                                 hitText: "Your Height",
//                                 icon: "assets/img/hight.png",
//                                 keyboardType: TextInputType.number,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Container(
//                               width: 50,
//                               height: 50,
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: TColor.secondaryG,
//                                 ),
//                                 borderRadius: BorderRadius.circular(15),
//                               ),
//                               child: Text(
//                                 "CM",
//                                 style: TextStyle(
//                                     color: TColor.white, fontSize: 12),
//                               ),
//                             )
//                           ],
//                         ),

//                         // =============================
//                         // 📜 TERMS & CONDITIONS CHECKBOX
//                         // =============================
//                         Row(
//                           children: [
//                             IconButton(
//                               onPressed: () {
//                                 setState(() {
//                                   isCheck = !isCheck;
//                                 });
//                               },
//                               icon: Icon(
//                                 isCheck
//                                     ? Icons.check_box_outlined
//                                     : Icons.check_box_outline_blank_outlined,
//                                 color: TColor.gray,
//                                 size: 20,
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(top: 8),
//                               child: Text(
//                                 "By continuing you accept our Privacy Policy and\nTerm of Use",
//                                 style:
//                                     TextStyle(color: TColor.gray, fontSize: 10),
//                               ),
//                             )
//                           ],
//                         ),

//                         SizedBox(height: media.width * 0.1),

//                         // =============================
//                         // 🚀 REGISTER BUTTON
//                         // Collects form data & calls signup API
//                         // =============================
//                         RoundButton(
//                             title: "Register",
//                             onPressed: () {
//                               final firstname = _firstNameController.text;
//                               final lastname = _lastNameController.text;
//                               final email = _emailController.text;
//                               final password = _passwordController.text;
//                               final gender = _genderController.text;
//                               final weight = _weightController.text;
//                               final height = _heighttController.text;

//                               _handleSignup(
//                                   context,
//                                   firstname,
//                                   lastname,
//                                   email,
//                                   password,
//                                   gender,
//                                   weight,
//                                   height);
//                             }),

//                         SizedBox(height: media.width * 0.04),

//                         // =============================
//                         // 🔐 NAVIGATION TO LOGIN
//                         // =============================
//                         TextButton(
//                           onPressed: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => const LoginView()));
//                           },
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Text(
//                                 "Already have an account? ",
//                                 style: TextStyle(
//                                   color: TColor.black,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                               Text(
//                                 "Login",
//                                 style: TextStyle(
//                                     color: TColor.black,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w700),
//                               )
//                             ],
//                           ),
//                         ),

//                         SizedBox(height: media.width * 0.04),
//                       ],
//                     ),
//                   ),
//                 ]),
//           ),
//         )));
//   }
// }
// =============================
// 📦 IMPORTS / DEPENDENCIES
// =============================
import 'package:flutter/material.dart';
import 'package:flutter_frontend/common/colo_extension.dart';
import 'package:flutter_frontend/common_widget/round_button.dart';
import 'package:flutter_frontend/common_widget/round_textfield.dart';
import 'package:flutter_frontend/view/login/login_view.dart';
import 'package:flutter_frontend/api_constants.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// =============================
// 🧾 SIGNUP SCREEN WIDGET
// =============================
class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

// =============================
// 🌐 API CALL: CREATE USER ACCOUNT
// =============================
void _handleSignup(
  BuildContext context,
  Map<String, String> signupData,
) async {
  try {
    final response = await http.post(
      Uri.parse(ApiConstants.createUser),
      body: signupData,
    );

    print(response.body);

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User Created Successfully')),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginView(
            userDataFromSignup: signupData,
          ),
        ),
      );
    } else {
      final res = json.decode(response.body);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${res['message'] ?? res['error']}')),
      );
    }
  } catch (e) {
    print("Error: ${e.toString()}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$e")),
    );
  }
}

// =============================
// 🌟 SIGNUP STATE
// =============================
class _SignUpViewState extends State<SignUpView> {
  bool isCheck = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _activityLevelController = TextEditingController();
  final TextEditingController _fitnessGoalController = TextEditingController();
  final TextEditingController _experienceLevelController = TextEditingController();
  final TextEditingController _weeklyWorkoutController = TextEditingController();
  final TextEditingController _injuriesController = TextEditingController();
  final TextEditingController _preferredIntensityController = TextEditingController();
  final TextEditingController _preferredWorkoutTimeController = TextEditingController();

  // =============================
  // 📅 DATE PICKER
  // =============================
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  // =============================
  // 🖼️ BUILD UI
  // =============================
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: TColor.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Text("Hey there,", style: TextStyle(color: TColor.gray, fontSize: 14)),
                Text("Create an Account",
                    style: TextStyle(color: TColor.black, fontSize: 20, fontWeight: FontWeight.w700)),
                SizedBox(height: media.width * 0.05),

                // 👤 First Name
                RoundTextField(
                  hitText: "First Name",
                  icon: "assets/img/user_text.png",
                  controller: _firstNameController,
                  keyboardType: TextInputType.name,
                ),
                SizedBox(height: media.width * 0.04),

                // 👤 Last Name
                RoundTextField(
                  hitText: "Last Name",
                  icon: "assets/img/user_text.png",
                  controller: _lastNameController,
                  keyboardType: TextInputType.name,
                ),
                SizedBox(height: media.width * 0.04),

                // 📧 Email
                RoundTextField(
                  hitText: "Email",
                  icon: "assets/img/email.png",
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: media.width * 0.04),

                // 🔒 Password
                RoundTextField(
                  hitText: "Password",
                  icon: "assets/img/lock.png",
                  obscureText: true,
                  controller: _passwordController,
                  rightIcon: TextButton(
                    onPressed: () {},
                    child: Image.asset(
                      "assets/img/show_password.png",
                      width: 20,
                      height: 20,
                      color: TColor.gray,
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // 🧬 Gender
                RoundTextField(
                  hitText: "Gender",
                  icon: "assets/img/gender.png",
                  controller: _genderController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _genderController.text.isEmpty ? null : _genderController.text,
                      items: ["Male", "Female", "Other"]
                          .map((gender) => DropdownMenuItem(
                                value: gender,
                                child: Text(gender, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _genderController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // ⚖️ Weight
                RoundTextField(
                  hitText: "Weight (KG)",
                  icon: "assets/img/weight.png",
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: media.width * 0.04),

                // 📏 Height
                RoundTextField(
                  hitText: "Height (CM)",
                  icon: "assets/img/hight.png",
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: media.width * 0.04),

                // 📅 Date of Birth
                GestureDetector(
                  onTap: () => _selectDate(context),
                  child: AbsorbPointer(
                    child: RoundTextField(
                      hitText: "Date of Birth",
                      icon: "assets/img/calendar.png",
                      controller: _dobController,
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // ⚡ Activity Level
                RoundTextField(
                  hitText: "Activity Level",
                  icon: "assets/img/activity.png",
                  controller: _activityLevelController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _activityLevelController.text.isEmpty ? null : _activityLevelController.text,
                      items: ["Sedentary", "Lightly Active", "Moderately Active", "Very Active"]
                          .map((level) => DropdownMenuItem(
                                value: level,
                                child: Text(level, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _activityLevelController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // 🎯 Fitness Goal
                RoundTextField(
                  hitText: "Fitness Goal",
                  icon: "assets/img/fitness.png",
                  controller: _fitnessGoalController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _fitnessGoalController.text.isEmpty ? null : _fitnessGoalController.text,
                      items: ["Weight Loss", "Muscle Gain", "General Fitness", "Endurance"]
                          .map((goal) => DropdownMenuItem(
                                value: goal,
                                child: Text(goal, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _fitnessGoalController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // 🏋️ Experience Level
                RoundTextField(
                  hitText: "Experience Level",
                  icon: "assets/img/experience.png",
                  controller: _experienceLevelController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _experienceLevelController.text.isEmpty ? null : _experienceLevelController.text,
                      items: ["Beginner", "Intermediate", "Advanced"]
                          .map((exp) => DropdownMenuItem(
                                value: exp,
                                child: Text(exp, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _experienceLevelController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // 📅 Weekly Workout Frequency
                RoundTextField(
                  hitText: "Weekly Workout Frequency",
                  icon: "assets/img/calendar.png",
                  controller: _weeklyWorkoutController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _weeklyWorkoutController.text.isEmpty ? null : _weeklyWorkoutController.text,
                      items: ["1-2 Days", "3-4 Days", "5-6 Days", "Everyday"]
                          .map((val) => DropdownMenuItem(
                                value: val,
                                child: Text(val, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _weeklyWorkoutController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // ⚠️ Injuries / Limitations
                RoundTextField(
                  hitText: "Injuries or Limitations",
                  icon: "assets/img/injury.png",
                  controller: _injuriesController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _injuriesController.text.isEmpty ? null : _injuriesController.text,
                      items: ["Yes", "No"]
                          .map((val) => DropdownMenuItem(
                                value: val,
                                child: Text(val, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _injuriesController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // 🔥 Preferred Intensity
                RoundTextField(
                  hitText: "Preferred Intensity",
                  icon: "assets/img/intensity.png",
                  controller: _preferredIntensityController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _preferredIntensityController.text.isEmpty ? null : _preferredIntensityController.text,
                      items: ["Low", "Medium", "High"]
                          .map((val) => DropdownMenuItem(
                                value: val,
                                child: Text(val, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _preferredIntensityController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.04),

                // ⏰ Preferred Workout Time
                RoundTextField(
                  hitText: "Preferred Workout Time",
                  icon: "assets/img/time.png",
                  controller: _preferredWorkoutTimeController,
                  rightIcon: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _preferredWorkoutTimeController.text.isEmpty ? null : _preferredWorkoutTimeController.text,
                      items: ["Morning", "Afternoon", "Evening", "Night"]
                          .map((val) => DropdownMenuItem(
                                value: val,
                                child: Text(val, style: TextStyle(fontSize: 12, color: TColor.gray)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _preferredWorkoutTimeController.text = value);
                      },
                    ),
                  ),
                ),
                SizedBox(height: media.width * 0.08),

                // ✅ Terms & Conditions
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => isCheck = !isCheck),
                      icon: Icon(
                        isCheck
                            ? Icons.check_box_outlined
                            : Icons.check_box_outline_blank_outlined,
                        color: TColor.gray,
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        "By continuing you accept our Privacy Policy and Terms of Use",
                        style: TextStyle(fontSize: 10),
                      ),
                    )
                  ],
                ),
                SizedBox(height: media.width * 0.08),

                // 🚀 Register Button
                RoundButton(
                  title: "Register",
                  onPressed: () {
                    if (!isCheck) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                "Please accept the Terms & Privacy Policy")),
                      );
                      return;
                    }

                    Map<String, String> signupData = {
                      'UserFirstName': _firstNameController.text,
                      'UserLastName': _lastNameController.text,
                      'UserEmail': _emailController.text,
                      'UserPassword': _passwordController.text,
                      'UserGender': _genderController.text,
                      'UserWeight': _weightController.text,
                      'UserHeight': _heightController.text,
                      'DateOfBirth': _dobController.text,
                      'ActivityLevel': _activityLevelController.text,
                      'FitnessGoal': _fitnessGoalController.text,
                      'ExperienceLevel': _experienceLevelController.text,
                      'WeeklyWorkoutFrequency': _weeklyWorkoutController.text,
                      'InjuriesOrLimitations': _injuriesController.text,
                      'PreferredIntensity': _preferredIntensityController.text,
                      'PreferredWorkoutTime': _preferredWorkoutTimeController.text,
                    };

                    _handleSignup(context, signupData);
                  },
                ),
                const SizedBox(height: 20),

                // 🔐 Login Redirect
                TextButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginView()));
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text("Already have an account? "),
                      Text("Login",
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}