// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/changepassword.dart';
// import 'package:streamlined/userhome.dart';
//
// import 'loginpage.dart';
//
//
// void main() {
//   runApp( SignUp(title: '',));
// }
//
// class SignUp extends StatefulWidget {
//   const SignUp({super.key, required this.title});
//
//   final String title;
//   @override
//   State<SignUp> createState() => _SignUpState();
//
// }
// class _SignUpState extends State<SignUp> {
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   final TextEditingController _emailtextController = TextEditingController();
//   final TextEditingController _phonenotextController = TextEditingController();
//   final TextEditingController _dobtextController = TextEditingController();
//   final TextEditingController _phototextController = TextEditingController();
//   final TextEditingController _citytextController = TextEditingController();
//   final TextEditingController _statetextController = TextEditingController();
//   final TextEditingController _passwordtextController = TextEditingController();
//   final TextEditingController _confirm_passwordtextController = TextEditingController();
//   String photo='';
//   String gender='';
//
//
//   File? _selectedImage;
//   Future<void> _chooseImage() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//       });
//     }
//     else {
//       Fluttertoast.showToast(msg: "No image selected");
//     }
//   }
//
//   Future<void> _sendData() async {
//     String uname = _nametextController.text;
//     String uemail = _emailtextController.text;
//     String uphone = _phonenotextController.text;
//     String uphoto = _phototextController.text;
//     String ucity = _citytextController.text;
//     String ustate = _statetextController.text;
//     String udob = _dobtextController.text;
//     String upassword = _passwordtextController.text;
//     String uconfirm_password = _confirm_passwordtextController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/user_signup/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['name'] = uname;
//     request.fields['email'] = uemail;
//     request.fields['phoneno'] = uphone;
//     request.fields['city'] = ucity;
//     request.fields['state'] = ustate;
//     request.fields['dob'] = udob;
//     request.fields['photo'] = photo;
//     request.fields['gender'] = gender;
//     request.fields['password'] = upassword;
//     request.fields['confirm_password'] = uconfirm_password;
//
//
//     if (_selectedImage != null) {
//       request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
//     }
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Submitted successfully.");
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>MyLoginPagee(title: '')));
//
//       } else {
//         Fluttertoast.showToast(msg: "Submission failed.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const UserHome()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 _selectedImage != null
//                     ? Image.file(_selectedImage!, height: 150)
//                     : const Text("No Image Selected"),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: _chooseImage,
//                   child: const Text("Choose Image"),
//                 ),
//                 const SizedBox(height: 20),
//
//
//                 TextFormField(
//                   controller: _nametextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Name',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Name is required';
//                     }
//                     return null;
//                   },
//                 ),
//
//
//
//
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _emailtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Email',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _phonenotextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Phone Number',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ), TextFormField(
//                   controller: _dobtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Date of Birth',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ), TextFormField(
//                   controller: _citytextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your City',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ), TextFormField(
//                   controller: _statetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your State',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ),
//
//                 RadioListTile(value: "Male", groupValue: gender, onChanged: (value) { setState(() {gender="Male";}); },title: Text("Male"),),
//                 RadioListTile(value: "Female", groupValue: gender, onChanged: (value) { setState(() {gender="Female";}); },title: Text("Female"),),
//                 RadioListTile(value: "Other", groupValue: gender, onChanged: (value) { setState(() {gender="Other";}); },title: Text("Other"),),
//
//                 const SizedBox(height: 20),
//
//                 TextFormField(
//                   controller: _passwordtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Password',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 TextFormField(
//                   controller: _confirm_passwordtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Confirm password',
//                     border: OutlineInputBorder(),
//                   ),
//
//                 ),
//
//
//
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       _sendData();
//                     } else {
//                       Fluttertoast.showToast(msg: "Please fix errors in the form");
//                     }
//                   },
//                   child: const Text("Submit"),
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/changepassword.dart';
import 'package:streamlined/userhome.dart';

import 'loginpage.dart';

void main() {
  runApp(SignUp(title: ''));
}

class SignUp extends StatefulWidget {
  const SignUp({super.key, required this.title});
  final String title;

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController = TextEditingController();
  final TextEditingController _emailtextController = TextEditingController();
  final TextEditingController _phonenotextController = TextEditingController();
  final TextEditingController _dobtextController = TextEditingController();
  final TextEditingController _phototextController = TextEditingController();
  final TextEditingController _citytextController = TextEditingController();
  final TextEditingController _statetextController = TextEditingController();
  final TextEditingController _passwordtextController = TextEditingController();
  final TextEditingController _confirm_passwordtextController =
  TextEditingController();

  String photo = '';
  String gender = '';
  File? _selectedImage;

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  late AnimationController _floatController;
  late AnimationController _entryController;
  late Animation<double> _floatAnimation;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideIn;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();

    _floatAnimation = Tween<double>(begin: -7, end: 7).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );

    _slideIn = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOutCubic),
      ),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  Future<void> _chooseImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    } else {
      Fluttertoast.showToast(msg: "No image selected");
    }
  }

  Future<void> _sendData() async {
    String uname = _nametextController.text;
    String uemail = _emailtextController.text;
    String uphone = _phonenotextController.text;
    String uphoto = _phototextController.text;
    String ucity = _citytextController.text;
    String ustate = _statetextController.text;
    String udob = _dobtextController.text;
    String upassword = _passwordtextController.text;
    String uconfirm_password = _confirm_passwordtextController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      return;
    }

    final uri = Uri.parse('$url/user_signup/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['name'] = uname;
    request.fields['email'] = uemail;
    request.fields['phoneno'] = uphone;
    request.fields['city'] = ucity;
    request.fields['state'] = ustate;
    request.fields['dob'] = udob;
    request.fields['photo'] = photo;
    request.fields['gender'] = gender;
    request.fields['password'] = upassword;
    request.fields['confirm_password'] = uconfirm_password;

    if (_selectedImage != null) {
      request.files.add(
          await http.MultipartFile.fromPath('photo', _selectedImage!.path));
    }

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(msg: "Submitted successfully.");
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MyLoginPagee(title: '')),
        );
      } else {
        Fluttertoast.showToast(msg: "Submission failed.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const UserHome()),
        );
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: [
            // ── Deep Space Background ──
            Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-0.3, -0.5),
                  radius: 1.4,
                  colors: [
                    Color(0xFF0D1B5E),
                    Color(0xFF060D2E),
                    Color(0xFF000510),
                  ],
                ),
              ),
            ),

            // ── Animated Orbs ──
            AnimatedBuilder(
              animation: _floatAnimation,
              builder: (context, _) {
                return Stack(
                  children: [
                    Positioned(
                      top: 40 + _floatAnimation.value,
                      right: -70,
                      child: _GlowOrb(
                          size: 230,
                          color: const Color(0xFF3B6EFF),
                          opacity: 0.22),
                    ),
                    Positioned(
                      bottom: 80 - _floatAnimation.value,
                      left: -80,
                      child: _GlowOrb(
                          size: 260,
                          color: const Color(0xFF8B5CF6),
                          opacity: 0.18),
                    ),
                    Positioned(
                      top: 300 - _floatAnimation.value * 0.5,
                      left: 10,
                      child: _GlowOrb(
                          size: 110,
                          color: const Color(0xFF06B6D4),
                          opacity: 0.13),
                    ),
                  ],
                );
              },
            ),

            // ── Floating Particles ──
            const _ParticleField(),

            // ── Main Scrollable Content ──
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 28),

                    // ── Header ──
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, _floatAnimation.value * 0.5),
                        child: child,
                      ),
                      child: _buildHeader(),
                    ),

                    const SizedBox(height: 24),

                    // ── Glass Form Card ──
                    FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: _buildFormCard(),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header (logo + title) ──
  Widget _buildHeader() {
    return Column(
      children: [
        // Logo icon — same queue token design
        Container(
          width: 110,
          height: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A3AFF), Color(0xFF7C3AED)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3B6EFF).withOpacity(0.6),
                blurRadius: 36,
                spreadRadius: 4,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(0.18),
              width: 1.5,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned(
                  top: 0, left: 0, right: 0,
                  height: 45,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.20),
                          Colors.white.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: CustomPaint(
                    size: const Size(90, 70),
                    painter: _ServiQLogoPainter(),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // App name
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'Servi',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              TextSpan(
                text: 'Q',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF60A5FA),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 4),
        Text(
          'Create your account',
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.45),
            letterSpacing: 2.2,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // ── Main glass form card ──
  Widget _buildFormCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.13),
              Colors.white.withOpacity(0.05),
            ],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(0.18),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 40,
              spreadRadius: -5,
              offset: const Offset(0, 20),
            ),
            BoxShadow(
              color: const Color(0xFF3B6EFF).withOpacity(0.1),
              blurRadius: 60,
              spreadRadius: -10,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Profile Photo Picker ──
                  _buildSectionTitle('Profile Photo'),
                  const SizedBox(height: 12),
                  _buildPhotoPicker(),
                  const SizedBox(height: 22),

                  // ── Personal Info section ──
                  _buildSectionTitle('Personal Information'),
                  const SizedBox(height: 14),

                  _buildFieldLabel('Full Name'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _nametextController,
                    hint: 'Enter your full name',
                    icon: Icons.person_outline_rounded,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('Email Address'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _emailtextController,
                    hint: 'Enter your email',
                    icon: Icons.alternate_email_rounded,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('Phone Number'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _phonenotextController,
                    hint: 'Enter your phone number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('Date of Birth'),
                  const SizedBox(height: 8),
                  _buildDobPicker(),
                  const SizedBox(height: 22),

                  // ── Location ──
                  _buildSectionTitle('Location'),
                  const SizedBox(height: 14),

                  _buildFieldLabel('City'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _citytextController,
                    hint: 'Enter your city',
                    icon: Icons.location_city_outlined,
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('State'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _statetextController,
                    hint: 'Enter your state',
                    icon: Icons.map_outlined,
                  ),
                  const SizedBox(height: 22),

                  // ── Gender ──
                  _buildSectionTitle('Gender'),
                  const SizedBox(height: 10),
                  _buildGenderSelector(),
                  const SizedBox(height: 22),

                  // ── Security ──
                  _buildSectionTitle('Security'),
                  const SizedBox(height: 14),

                  _buildFieldLabel('Password'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _passwordtextController,
                    hint: '••••••••',
                    icon: Icons.lock_outline_rounded,
                    obscureText: !_isPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF1E293B).withOpacity(0.5),
                        size: 20,
                      ),
                      onPressed: () => setState(
                              () => _isPasswordVisible = !_isPasswordVisible),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('Confirm Password'),
                  const SizedBox(height: 8),
                  _buildGlassField(
                    controller: _confirm_passwordtextController,
                    hint: '••••••••',
                    icon: Icons.lock_outline_rounded,
                    obscureText: !_isConfirmPasswordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: const Color(0xFF1E293B).withOpacity(0.5),
                        size: 20,
                      ),
                      onPressed: () => setState(() =>
                      _isConfirmPasswordVisible =
                      !_isConfirmPasswordVisible),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ── Submit Button ──
                  _AnimatedSubmitButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _sendData();
                      } else {
                        Fluttertoast.showToast(
                            msg: "Please fix errors in the form");
                      }
                    },
                  ),

                  const SizedBox(height: 20),

                  // ── Already have account ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?  ',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 14,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MyLoginPagee(title: ''),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF3B6EFF),
                                Color(0xFF8B5CF6)
                              ],
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Photo Picker ──
  Widget _buildPhotoPicker() {
    return GestureDetector(
      onTap: _chooseImage,
      child: Container(
        width: double.infinity,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.88),
          border: Border.all(
            color: const Color(0xFF3B6EFF).withOpacity(0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: _selectedImage != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.file(
            _selectedImage!,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF3B6EFF).withOpacity(0.15),
                    const Color(0xFF8B5CF6).withOpacity(0.15),
                  ],
                ),
              ),
              child: const Icon(
                Icons.add_a_photo_outlined,
                color: Color(0xFF3B6EFF),
                size: 22,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap to upload photo',
              style: TextStyle(
                color: const Color(0xFF1E293B).withOpacity(0.55),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Gender Selector ──
  Widget _buildGenderSelector() {
    final options = ['Male', 'Female', 'Other'];
    final icons = [
      Icons.male_rounded,
      Icons.female_rounded,
      Icons.transgender_rounded
    ];

    return Row(
      children: List.generate(options.length, (i) {
        final selected = gender == options[i];
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => gender = options[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: i < options.length - 1 ? 10 : 0),
              padding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: selected
                    ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
                )
                    : null,
                color: selected ? null : Colors.white.withOpacity(0.88),
                border: Border.all(
                  color: selected
                      ? Colors.transparent
                      : Colors.white.withOpacity(0.3),
                  width: 1,
                ),
                boxShadow: selected
                    ? [
                  BoxShadow(
                    color:
                    const Color(0xFF3B6EFF).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
                    : [],
              ),
              child: Column(
                children: [
                  Icon(
                    icons[i],
                    color: selected
                        ? Colors.white
                        : const Color(0xFF1E293B).withOpacity(0.55),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    options[i],
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(0xFF1E293B).withOpacity(0.7),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── Section title ──
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 18,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  // ── Date of Birth Picker ──
  Widget _buildDobPicker() {
    return GestureDetector(
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          initialDate: _dobtextController.text.isNotEmpty
              ? DateTime.tryParse(_dobtextController.text) ??
              DateTime(now.year - 18, now.month, now.day)
              : DateTime(now.year - 18, now.month, now.day),
          firstDate: DateTime(1900),
          lastDate: DateTime(now.year - 5, now.month, now.day),
          builder: (context, child) {
            return Theme(
              data: ThemeData.dark().copyWith(
                colorScheme: const ColorScheme.dark(
                  primary: Color(0xFF3B6EFF),
                  onPrimary: Colors.white,
                  surface: Color(0xFF0D1B5E),
                  onSurface: Colors.white,
                ),
                dialogBackgroundColor: const Color(0xFF060D2E),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF60A5FA),
                  ),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          final formatted =
              '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
          setState(() {
            _dobtextController.text = formatted;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withOpacity(0.88),
          border: Border.all(
            color: Colors.white.withOpacity(0.6),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(
              Icons.cake_outlined,
              color: const Color(0xFF1E293B).withOpacity(0.5),
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _dobtextController.text.isNotEmpty
                    ? _dobtextController.text
                    : 'YYYY-MM-DD',
                style: TextStyle(
                  color: _dobtextController.text.isNotEmpty
                      ? const Color(0xFF1E293B)
                      : const Color(0xFF1E293B).withOpacity(0.4),
                  fontSize: _dobtextController.text.isNotEmpty ? 15 : 14,
                  fontWeight: _dobtextController.text.isNotEmpty
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ),
            ),
            Icon(
              Icons.calendar_month_rounded,
              color: const Color(0xFF3B6EFF).withOpacity(0.7),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // ── Field label ──
  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        color: Colors.white.withOpacity(0.7),
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }

  // ── Glass text field ──
  Widget _buildGlassField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.88),
        border: Border.all(
          color: Colors.white.withOpacity(0.6),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: const Color(0xFF1E293B).withOpacity(0.4),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFF1E293B).withOpacity(0.5),
            size: 20,
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          errorStyle: const TextStyle(
            color: Color(0xFFFF6B6B),
            fontSize: 11,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Supporting Widgets ──
// ─────────────────────────────────────────────

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;

  const _GlowOrb(
      {required this.size, required this.color, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withOpacity(opacity), color.withOpacity(0)],
        ),
      ),
    );
  }
}

// ── Animated Submit Button ──
class _AnimatedSubmitButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _AnimatedSubmitButton({required this.onPressed});

  @override
  State<_AnimatedSubmitButton> createState() => _AnimatedSubmitButtonState();
}

class _AnimatedSubmitButtonState extends State<_AnimatedSubmitButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.96)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (context, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF8C00), Color(0xFFFF5500)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B00).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: -2,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0, left: 0, right: 0,
                height: 27,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withOpacity(0.2),
                        Colors.white.withOpacity(0),
                      ],
                    ),
                  ),
                ),
              ),
              const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Create Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded,
                        color: Colors.white, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Floating Particle Field ──
class _ParticleField extends StatefulWidget {
  const _ParticleField();

  @override
  State<_ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<_ParticleField>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles =
  List.generate(18, (i) => _Particle(seed: i));

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(seconds: 6))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => CustomPaint(
        painter: _ParticlePainter(_particles, _controller.value),
        size: Size.infinite,
      ),
    );
  }
}

class _Particle {
  final double x, y, size, speed, opacity;
  _Particle({required int seed})
      : x = (seed * 137.508) % 1.0,
        y = (seed * 73.291) % 1.0,
        size = 1.5 + (seed % 3),
        speed = 0.3 + (seed % 5) * 0.1,
        opacity = 0.2 + (seed % 4) * 0.1;
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;
  _ParticlePainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final y = (p.y + progress * p.speed) % 1.0;
      canvas.drawCircle(
        Offset(p.x * size.width, y * size.height),
        p.size,
        Paint()
          ..color = Colors.white.withOpacity(p.opacity)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => true;
}

// ── ServiQ Queue/Token Logo Painter ──
class _ServiQLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    // 3 person tokens on the right
    final persons = [
      [0.78, 0.30, 0.055, 0.45],
      [0.78, 0.52, 0.065, 0.65],
      [0.78, 0.74, 0.075, 0.90],
    ];

    for (int i = 0; i < persons.length; i++) {
      final cx = persons[i][0] * w;
      final cy = persons[i][1] * h;
      final r = persons[i][2] * w;
      final op = persons[i][3];

      canvas.drawCircle(
        Offset(cx, cy),
        r,
        Paint()
          ..color = Colors.white.withOpacity(op)
          ..style = PaintingStyle.fill,
      );

      canvas.drawArc(
        Rect.fromCenter(
            center: Offset(cx, cy + r * 3.2),
            width: r * 3.4,
            height: r * 2.2),
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = Colors.white.withOpacity(op * 0.75)
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 1.6
          ..strokeCap = StrokeCap.round,
      );
    }

    // Dashed queue line
    final dashCount = 5;
    final lineY = h * 0.50;
    final lineStartX = w * 0.20;
    final lineEndX = w * 0.68;
    final dashLen = (lineEndX - lineStartX) / (dashCount * 2 - 1);
    for (int i = 0; i < dashCount; i++) {
      final x = lineStartX + i * dashLen * 2;
      canvas.drawLine(Offset(x, lineY), Offset(x + dashLen * 0.85, lineY), linePaint);
    }

    // Arrow head
    final arrowPath = Path()
      ..moveTo(w * 0.24, lineY - h * 0.04)
      ..lineTo(w * 0.19, lineY)
      ..lineTo(w * 0.24, lineY + h * 0.04);
    canvas.drawPath(
      arrowPath,
      Paint()
        ..color = Colors.white.withOpacity(0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Hexagonal front token
    final tokenCX = w * 0.24;
    final tokenCY = h * 0.50;
    final tokenR = w * 0.155;

    canvas.drawCircle(Offset(tokenCX, tokenCY), tokenR * 1.55,
        Paint()..color = const Color(0xFF06B6D4).withOpacity(0.18));
    canvas.drawCircle(Offset(tokenCX, tokenCY), tokenR * 1.28,
        Paint()..color = const Color(0xFF06B6D4).withOpacity(0.28));

    final hexPath = Path();
    for (int i = 0; i < 6; i++) {
      final angle = math.pi / 6 + i * math.pi / 3;
      final px = tokenCX + tokenR * math.cos(angle);
      final py = tokenCY + tokenR * math.sin(angle);
      if (i == 0) hexPath.moveTo(px, py);
      else hexPath.lineTo(px, py);
    }
    hexPath.close();

    canvas.drawPath(
      hexPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF06B6D4), Color(0xFF2563EB)],
        ).createShader(Rect.fromCenter(
            center: Offset(tokenCX, tokenCY),
            width: tokenR * 2,
            height: tokenR * 2))
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      hexPath,
      Paint()
        ..color = Colors.white.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Number inside hex
    final tp = TextPainter(
      text: const TextSpan(
        text: '1',
        style: TextStyle(
            color: Colors.white, fontSize: 13, fontWeight: FontWeight.w900),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(tokenCX - tp.width / 2, tokenCY - tp.height / 2));

    // Green checkmark
    canvas.drawPath(
      Path()
        ..moveTo(tokenCX - w * 0.035, tokenCY - tokenR * 1.55)
        ..lineTo(tokenCX - w * 0.005, tokenCY - tokenR * 1.28)
        ..lineTo(tokenCX + w * 0.055, tokenCY - tokenR * 1.72),
      Paint()
        ..color = const Color(0xFF4ADE80)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(
      Offset(tokenCX + w * 0.075, tokenCY - tokenR * 1.52),
      w * 0.025,
      Paint()..color = const Color(0xFF4ADE80),
    );
  }

  @override
  bool shouldRepaint(_ServiQLogoPainter old) => false;
}