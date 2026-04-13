// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/userhome.dart';
// import 'package:streamlined/viewprofile.dart';
//
//
// void main() {
//   runApp( EditProfile(title: '',));
// }
//
// class EditProfile extends StatefulWidget {
//   const EditProfile({super.key, required this.title});
//
//   final String title;
//   @override
//   State<EditProfile> createState() => _EditProfileState();
//
// }
// class _EditProfileState extends State<EditProfile> {
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   final TextEditingController _emailtextController = TextEditingController();
//   final TextEditingController _phonenotextController = TextEditingController();
//   final TextEditingController _dobtextController = TextEditingController();
//   final TextEditingController _phototextController = TextEditingController();
//   final TextEditingController _citytextController = TextEditingController();
//   final TextEditingController _statetextController = TextEditingController();
//
//   _EditProfileState(){
//     _send_data();
//   }
//
//   String photo_='';
//   String gender_='';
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
//     String ucity = _citytextController.text;
//     String ustate = _statetextController.text;
//     String udob = _dobtextController.text;
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/user_editprofile/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['lid'] = lid.toString();
//     request.fields['name'] = uname;
//     request.fields['email'] = uemail;
//     request.fields['phoneno'] = uphone;
//     request.fields['city'] = ucity;
//     request.fields['state'] = ustate;
//     request.fields['dob'] = udob;
//     request.fields['photo'] = photo_;
//     request.fields['gender'] = gender_;
//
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
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewProfilePage(title: '',)));
//       } else {
//         Fluttertoast.showToast(msg: "Submission failed.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: $e");
//     }
//   }
//
//   void _send_data() async{
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String img = sh.getString('img_url').toString();
//     String lid = sh.getString('lid').toString();
//
//     final urls = Uri.parse('$url/user_viewprofile/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid':lid
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status=='ok') {
//           String name=jsonDecode(response.body)['name'];
//           String dob=jsonDecode(response.body)['dob'];
//           String gender=jsonDecode(response.body)['gender'];
//           String email=jsonDecode(response.body)['email'];
//           String phone=jsonDecode(response.body)['phoneno'];
//           String state=jsonDecode(response.body)['state'];
//           String city=jsonDecode(response.body)['city'];
//           String photo=img+jsonDecode(response.body)['photo'];
//
//           setState(() {
//
//             _nametextController.text= name;
//             _dobtextController.text= dob;
//             _emailtextController.text= email;
//             _phonenotextController.text= phone;
//             _citytextController.text= city;
//             _statetextController.text= state;
//             gender_=gender;
//             photo_= photo;
//           });
//
//
//         }else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       }
//       else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     }
//     catch (e){
//       Fluttertoast.showToast(msg: e.toString());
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
//                     :  Image.network(photo_,height: 100,),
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
//                 RadioListTile(value: "Male", groupValue: gender_, onChanged: (value) { setState(() {gender_="Male";}); },title: Text("Male"),),
//                 RadioListTile(value: "Female", groupValue: gender_, onChanged: (value) { setState(() {gender_="Female";}); },title: Text("Female"),),
//                 RadioListTile(value: "Other", groupValue: gender_, onChanged: (value) { setState(() {gender_="Other";}); },title: Text("Other"),),
//
//                 const SizedBox(height: 20),
//
//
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
import 'package:streamlined/userhome.dart';
import 'package:streamlined/viewprofile.dart';

void main() {
  runApp(EditProfile(title: ''));
}

class EditProfile extends StatefulWidget {
  const EditProfile({super.key, required this.title});
  final String title;

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile>
    with TickerProviderStateMixin {

  // ── Controllers (original — unchanged) ──
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController      = TextEditingController();
  final TextEditingController _emailtextController     = TextEditingController();
  final TextEditingController _phonenotextController   = TextEditingController();
  final TextEditingController _dobtextController       = TextEditingController();
  final TextEditingController _phototextController     = TextEditingController();
  final TextEditingController _citytextController      = TextEditingController();
  final TextEditingController _statetextController     = TextEditingController();

  String photo_  = '';
  String gender_ = '';
  File?  _selectedImage;
  bool   _isLoading = false;

  // ── Animations ──
  late AnimationController _floatController;
  late AnimationController _entryController;
  late Animation<double>   _floatAnimation;
  late Animation<double>   _fadeIn;
  late Animation<Offset>   _slideIn;

  _EditProfileState() {
    _send_data();
  }

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _floatAnimation = Tween<double>(begin: -6, end: 6).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );

    _slideIn = Tween<Offset>(
      begin: const Offset(0, 0.3),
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
    _nametextController.dispose();
    _emailtextController.dispose();
    _phonenotextController.dispose();
    _dobtextController.dispose();
    _phototextController.dispose();
    _citytextController.dispose();
    _statetextController.dispose();
    super.dispose();
  }

  // ── Image picker (original — unchanged) ──
  Future<void> _chooseImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _selectedImage = File(pickedFile.path));
    } else {
      Fluttertoast.showToast(msg: "No image selected");
    }
  }

  // ── Date picker ──
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: now,
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF3B6EFF),
            onPrimary: Colors.white,
            surface: Color(0xFF0D1B5E),
            onSurface: Colors.white,
          ),
          dialogBackgroundColor: const Color(0xFF060D2E),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _dobtextController.text =
        "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UserHome()),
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
              builder: (_, __) => Stack(
                children: [
                  Positioned(
                    top: 50 + _floatAnimation.value,
                    right: -70,
                    child: _GlowOrb(
                        size: 240,
                        color: const Color(0xFFEC4899),
                        opacity: 0.17),
                  ),
                  Positioned(
                    bottom: 120 - _floatAnimation.value,
                    left: -80,
                    child: _GlowOrb(
                        size: 270,
                        color: const Color(0xFF8B5CF6),
                        opacity: 0.15),
                  ),
                  Positioned(
                    top: 260 - _floatAnimation.value * 0.4,
                    left: 10,
                    child: _GlowOrb(
                        size: 120,
                        color: const Color(0xFF3B6EFF),
                        opacity: 0.12),
                  ),
                ],
              ),
            ),

            // ── Particles ──
            const _ParticleField(),

            // ── Content ──
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(context),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding:
                          const EdgeInsets.fromLTRB(20, 12, 20, 40),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                // ── Avatar Picker ──
                                _buildAvatarPicker(),

                                const SizedBox(height: 24),

                                // ── Personal Info Card ──
                                _buildSectionCard(
                                  label: 'Personal Information',
                                  icon: Icons.person_outline_rounded,
                                  children: [
                                    _buildGlassField(
                                      controller: _nametextController,
                                      label: 'Full Name',
                                      hint: 'Enter your name',
                                      icon: Icons.person_outline_rounded,
                                      color: const Color(0xFF60A5FA),
                                      validator: (v) =>
                                      (v == null || v.trim().isEmpty)
                                          ? 'Name is required'
                                          : null,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildGlassField(
                                      controller: _emailtextController,
                                      label: 'Email Address',
                                      hint: 'Enter your email',
                                      icon: Icons.alternate_email_rounded,
                                      color: const Color(0xFF8B5CF6),
                                      keyboardType:
                                      TextInputType.emailAddress,
                                    ),
                                    const SizedBox(height: 16),
                                    _buildGlassField(
                                      controller: _phonenotextController,
                                      label: 'Phone Number',
                                      hint: 'Enter your phone',
                                      icon: Icons.phone_outlined,
                                      color: const Color(0xFF10B981),
                                      keyboardType: TextInputType.phone,
                                    ),
                                    const SizedBox(height: 16),
                                    // DOB with date picker
                                    _buildFieldLabel(
                                        'Date of Birth',
                                        const Color(0xFFEC4899)),
                                    const SizedBox(height: 8),
                                    GestureDetector(
                                      onTap: _pickDate,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(14),
                                          color: Colors.white
                                              .withOpacity(0.88),
                                          border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.6),
                                              width: 1),
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.12),
                                                blurRadius: 10,
                                                offset:
                                                const Offset(0, 4)),
                                          ],
                                        ),
                                        child: AbsorbPointer(
                                          child: TextFormField(
                                            controller: _dobtextController,
                                            readOnly: true,
                                            style: const TextStyle(
                                                color: Color(0xFF1E293B),
                                                fontSize: 15,
                                                fontWeight:
                                                FontWeight.w500),
                                            decoration: InputDecoration(
                                              hintText: 'YYYY-MM-DD',
                                              hintStyle: TextStyle(
                                                  color: const Color(
                                                      0xFF1E293B)
                                                      .withOpacity(0.4),
                                                  fontSize: 14),
                                              prefixIcon: Icon(
                                                  Icons.cake_outlined,
                                                  color: const Color(
                                                      0xFFEC4899)
                                                      .withOpacity(0.7),
                                                  size: 20),
                                              suffixIcon: Icon(
                                                  Icons
                                                      .calendar_today_rounded,
                                                  color: const Color(
                                                      0xFF1E293B)
                                                      .withOpacity(0.4),
                                                  size: 18),
                                              border: InputBorder.none,
                                              contentPadding:
                                              const EdgeInsets
                                                  .symmetric(
                                                  horizontal: 16,
                                                  vertical: 16),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 18),

                                // ── Location Card ──
                                _buildSectionCard(
                                  label: 'Location',
                                  icon: Icons.location_on_outlined,
                                  children: [
                                    _buildGlassField(
                                      controller: _citytextController,
                                      label: 'City',
                                      hint: 'Enter your city',
                                      icon: Icons.location_city_outlined,
                                      color: const Color(0xFFF59E0B),
                                    ),
                                    const SizedBox(height: 16),
                                    _buildGlassField(
                                      controller: _statetextController,
                                      label: 'State',
                                      hint: 'Enter your state',
                                      icon: Icons.map_outlined,
                                      color: const Color(0xFF06B6D4),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 18),

                                // ── Gender Card ──
                                _buildSectionCard(
                                  label: 'Gender',
                                  icon: Icons.wc_rounded,
                                  children: [
                                    Row(
                                      children: [
                                        _GenderChip(
                                          label: 'Male',
                                          icon: Icons.male_rounded,
                                          selected: gender_ == 'Male',
                                          onTap: () => setState(
                                                  () => gender_ = 'Male'),
                                        ),
                                        const SizedBox(width: 10),
                                        _GenderChip(
                                          label: 'Female',
                                          icon: Icons.female_rounded,
                                          selected: gender_ == 'Female',
                                          onTap: () => setState(
                                                  () => gender_ = 'Female'),
                                        ),
                                        const SizedBox(width: 10),
                                        _GenderChip(
                                          label: 'Other',
                                          icon: Icons.transgender_rounded,
                                          selected: gender_ == 'Other',
                                          onTap: () => setState(
                                                  () => gender_ = 'Other'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 30),

                                // ── Submit Button ──
                                _AnimatedSubmitButton(
                                  onPressed: _isLoading ? null : _onSubmit,
                                  isLoading: _isLoading,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // TOP BAR
  // ─────────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 10, 22, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white.withOpacity(0.1),
                border: Border.all(
                    color: Colors.white.withOpacity(0.15), width: 1),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 16),
            ),
          ),
          const SizedBox(width: 6),
          RichText(
            text: const TextSpan(children: [
              TextSpan(
                  text: 'Edit ',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              TextSpan(
                  text: 'Profile',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF60A5FA))),
            ]),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────
  // AVATAR PICKER
  // ─────────────────────────────────────
  Widget _buildAvatarPicker() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _floatAnimation.value * 0.35),
        child: child,
      ),
      child: Center(
        child: GestureDetector(
          onTap: _chooseImage,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              // Glow ring
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0xFFEC4899).withOpacity(0.5),
                        blurRadius: 24,
                        spreadRadius: 2),
                  ],
                ),
              ),
              Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withOpacity(0.55), width: 3),
                ),
              ),
              // Photo
              ClipOval(
                child: _selectedImage != null
                    ? Image.file(_selectedImage!,
                    width: 96, height: 96, fit: BoxFit.cover)
                    : photo_.isNotEmpty
                    ? Image.network(photo_,
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _defaultAvatar())
                    : _defaultAvatar(),
              ),
              // Camera badge
              Container(
                width: 32,
                height: 32,
                margin: const EdgeInsets.only(right: 4, bottom: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF8C00), Color(0xFFFF5500)],
                  ),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                        color: const Color(0xFFFF6B00).withOpacity(0.5),
                        blurRadius: 8),
                  ],
                ),
                child: const Icon(Icons.camera_alt_rounded,
                    color: Colors.white, size: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _defaultAvatar() => Container(
    width: 96,
    height: 96,
    color: const Color(0xFF1A3AFF).withOpacity(0.3),
    child: const Icon(Icons.person_rounded,
        color: Colors.white, size: 48),
  );

  // ─────────────────────────────────────
  // SECTION CARD
  // ─────────────────────────────────────
  Widget _buildSectionCard({
    required String label,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.12),
            Colors.white.withOpacity(0.04),
          ],
        ),
        border: Border.all(
            color: Colors.white.withOpacity(0.15), width: 1.1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.28),
              blurRadius: 26,
              spreadRadius: -5,
              offset: const Offset(0, 12)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header
            Row(
              children: [
                Container(
                  width: 3,
                  height: 16,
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
                Icon(icon, color: Colors.white.withOpacity(0.5), size: 15),
                const SizedBox(width: 6),
                Text(label,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.2)),
              ],
            ),
            const SizedBox(height: 18),
            ...children,
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // FIELD HELPERS
  // ─────────────────────────────────────
  Widget _buildFieldLabel(String label, Color color) {
    return Text(
      label,
      style: TextStyle(
          color: Colors.white.withOpacity(0.65),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3),
    );
  }

  Widget _buildGlassField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label, color),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white.withOpacity(0.88),
            border:
            Border.all(color: Colors.white.withOpacity(0.6), width: 1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4)),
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
                fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                  color: const Color(0xFF1E293B).withOpacity(0.4),
                  fontSize: 14),
              prefixIcon: Icon(icon,
                  color: color.withOpacity(0.7), size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // SUBMIT
  // ─────────────────────────────────────
  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _sendData();
    } else {
      Fluttertoast.showToast(msg: "Please fix errors in the form");
    }
  }

  // ─────────────────────────────────────
  // FETCH DATA  (original _send_data — unchanged)
  // ─────────────────────────────────────
  void _send_data() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String img = sh.getString('img_url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/user_viewprofile/');
    try {
      final response = await http.post(urls, body: {'lid': lid});
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          setState(() {
            _nametextController.text    = jsonDecode(response.body)['name'];
            _dobtextController.text     = jsonDecode(response.body)['dob'];
            _emailtextController.text   = jsonDecode(response.body)['email'];
            _phonenotextController.text = jsonDecode(response.body)['phoneno'];
            _citytextController.text    = jsonDecode(response.body)['city'];
            _statetextController.text   = jsonDecode(response.body)['state'];
            gender_ = jsonDecode(response.body)['gender'];
            photo_  = img + jsonDecode(response.body)['photo'];
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  // ── SEND EDIT DATA (original _sendData — unchanged) ──
  Future<void> _sendData() async {
    setState(() => _isLoading = true);

    String uname  = _nametextController.text;
    String uemail = _emailtextController.text;
    String uphone = _phonenotextController.text;
    String ucity  = _citytextController.text;
    String ustate = _statetextController.text;
    String udob   = _dobtextController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/user_editprofile/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid']     = lid.toString();
    request.fields['name']    = uname;
    request.fields['email']   = uemail;
    request.fields['phoneno'] = uphone;
    request.fields['city']    = ucity;
    request.fields['state']   = ustate;
    request.fields['dob']     = udob;
    request.fields['photo']   = photo_;
    request.fields['gender']  = gender_;

    if (_selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath(
          'photo', _selectedImage!.path));
    }

    try {
      var response = await request.send();
      var respStr  = await response.stream.bytesToString();
      var data     = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(msg: "Profile updated successfully.");
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => ViewProfilePage(title: '')),
        );
      } else {
        Fluttertoast.showToast(msg: "Submission failed.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }
}

// ─────────────────────────────────────────────
// ── Gender Chip ──
// ─────────────────────────────────────────────
class _GenderChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _GenderChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: selected
                ? const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
            )
                : null,
            color: selected ? null : Colors.white.withOpacity(0.08),
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : Colors.white.withOpacity(0.15),
              width: 1,
            ),
            boxShadow: selected
                ? [
              BoxShadow(
                  color: const Color(0xFF3B6EFF).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4))
            ]
                : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  color: selected
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  size: 20),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                    color: selected
                        ? Colors.white
                        : Colors.white.withOpacity(0.4),
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Animated Submit Button ──
// ─────────────────────────────────────────────
class _AnimatedSubmitButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const _AnimatedSubmitButton(
      {required this.onPressed, this.isLoading = false});

  @override
  State<_AnimatedSubmitButton> createState() =>
      _AnimatedSubmitButtonState();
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
      onTapDown: widget.onPressed != null ? (_) => _ctrl.forward() : null,
      onTapUp: widget.onPressed != null
          ? (_) {
        _ctrl.reverse();
        widget.onPressed!();
      }
          : null,
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: widget.onPressed != null ? 1.0 : 0.6,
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
                Center(
                  child: widget.isLoading
                      ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2.5),
                  )
                      : const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.save_rounded,
                          color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Save Changes',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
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
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(colors: [
        color.withOpacity(opacity),
        color.withOpacity(0)
      ]),
    ),
  );
}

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
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 7))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (_, __) => CustomPaint(
      painter: _ParticlePainter(_particles, _controller.value),
      size: Size.infinite,
    ),
  );
}

class _Particle {
  final double x, y, size, speed, opacity;

  _Particle({required int seed})
      : x = (seed * 137.508) % 1.0,
        y = (seed * 73.291) % 1.0,
        size = 1.5 + (seed % 3),
        speed = 0.25 + (seed % 5) * 0.08,
        opacity = 0.14 + (seed % 4) * 0.07;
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