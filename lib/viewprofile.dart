// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'editprofile.dart';
// void main() {
//   runApp(const ViewProfile());
// }
//
// class ViewProfile extends StatelessWidget {
//   const ViewProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Profile',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const ViewProfilePage(title: 'View Profile'),
//     );
//   }
// }
//
// class ViewProfilePage extends StatefulWidget {
//   const ViewProfilePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewProfilePage> createState() => _ViewProfilePageState();
// }
//
// class _ViewProfilePageState extends State<ViewProfilePage> {
//
//   _ViewProfilePageState()
//   {
//     _send_data();
//   }
//   @override
//   Widget build(BuildContext context) {
//
//
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: BackButton( ),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           title: Text(widget.title),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//
//
//               CircleAvatar(radius: 50,),
//               Column(
//                 children: [
//                   Image(image: NetworkImage(photo_),height: 100,width: 100,),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(name_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(dob_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(gender_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(email_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(phone_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(city_),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(5),
//                     child: Text(state_),
//                   ),
//
//
//                 ],
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(context, MaterialPageRoute(
//                     builder: (context) => EditProfile(title: "Edit Profile"),));
//                 },
//                 child: Text("Edit Profile"),
//               ),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   String name_="";
//   String dob_="";
//   String gender_="";
//   String email_="";
//   String phone_="";
//   String photo_="";
//   String state_="";
//   String city_="";
//
//   void _send_data() async{
//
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
//             name_= name;
//             dob_= dob;
//             gender_= gender;
//             email_= email;
//             phone_= phone;
//             photo_= photo;
//             city_= city;
//             state_= state;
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
// }

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'editprofile.dart';

void main() {
  runApp(const ViewProfile());
}

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Profile',
      debugShowCheckedModeBanner: false,
      home: const ViewProfilePage(title: 'View Profile'),
    );
  }
}

class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key, required this.title});
  final String title;

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage>
    with TickerProviderStateMixin {

  // ── Data fields ──
  String name_   = "";
  String dob_    = "";
  String gender_ = "";
  String email_  = "";
  String phone_  = "";
  String photo_  = "";
  String state_  = "";
  String city_   = "";
  bool   _loading = true;

  // ── Animations ──
  late AnimationController _floatController;
  late AnimationController _entryController;
  late Animation<double>   _floatAnimation;
  late Animation<double>   _fadeIn;
  late Animation<Offset>   _slideIn;

  _ViewProfilePageState() {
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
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
                        opacity: 0.18),
                  ),
                  Positioned(
                    bottom: 120 - _floatAnimation.value,
                    left: -80,
                    child: _GlowOrb(
                        size: 270,
                        color: const Color(0xFF8B5CF6),
                        opacity: 0.16),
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
                  // ── Custom AppBar ──
                  _buildTopBar(context),

                  // ── Body ──
                  Expanded(
                    child: _loading
                        ? const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF3B6EFF),
                        strokeWidth: 2.5,
                      ),
                    )
                        : FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(
                              20, 10, 20, 30),
                          child: Column(
                            children: [
                              // ── Avatar Hero Card ──
                              AnimatedBuilder(
                                animation: _floatAnimation,
                                builder: (_, child) =>
                                    Transform.translate(
                                      offset: Offset(
                                          0, _floatAnimation.value * 0.4),
                                      child: child,
                                    ),
                                child: _buildAvatarCard(),
                              ),

                              const SizedBox(height: 24),

                              // ── Info Glass Card ──
                              _buildInfoCard(),

                              const SizedBox(height: 24),

                              // ── Edit Profile Button ──
                              _buildEditButton(context),
                            ],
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
          // Back button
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
          // Title
          RichText(
            text: const TextSpan(children: [
              TextSpan(
                  text: 'My ',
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
  // AVATAR HERO CARD
  // ─────────────────────────────────────
  Widget _buildAvatarCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.14),
            Colors.white.withOpacity(0.05),
          ],
        ),
        border: Border.all(
            color: Colors.white.withOpacity(0.18), width: 1.2),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 36,
              spreadRadius: -6,
              offset: const Offset(0, 16)),
          BoxShadow(
              color: const Color(0xFFEC4899).withOpacity(0.1),
              blurRadius: 50,
              spreadRadius: -8,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          // Avatar with ring glow
          Stack(
            alignment: Alignment.center,
            children: [
              // Outer glow ring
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
              // White ring
              Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withOpacity(0.6), width: 3),
                ),
              ),
              // Photo
              ClipOval(
                child: photo_.isNotEmpty
                    ? Image.network(
                  photo_,
                  width: 96,
                  height: 96,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _defaultAvatar(),
                )
                    : _defaultAvatar(),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Name
          Text(
            name_.isNotEmpty ? name_ : 'User',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),

          const SizedBox(height: 6),

          // Gender badge + ServiQ member badge
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (gender_.isNotEmpty)
                _Badge(
                  label: gender_,
                  icon: gender_ == 'Male'
                      ? Icons.male_rounded
                      : gender_ == 'Female'
                      ? Icons.female_rounded
                      : Icons.transgender_rounded,
                  color: const Color(0xFF3B6EFF),
                ),
              if (gender_.isNotEmpty) const SizedBox(width: 8),
              _Badge(
                label: 'ServiQ Member',
                icon: Icons.verified_rounded,
                color: const Color(0xFF10B981),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      width: 96,
      height: 96,
      color: const Color(0xFF1A3AFF).withOpacity(0.3),
      child: const Icon(Icons.person_rounded, color: Colors.white, size: 48),
    );
  }

  // ─────────────────────────────────────
  // INFO CARD
  // ─────────────────────────────────────
  Widget _buildInfoCard() {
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
              color: Colors.black.withOpacity(0.3),
              blurRadius: 28,
              spreadRadius: -5,
              offset: const Offset(0, 12)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section label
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
                  const Text('Personal Details',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.2)),
                ],
              ),

              const SizedBox(height: 18),

              _InfoRow(
                icon: Icons.person_outline_rounded,
                label: 'Full Name',
                value: name_,
                color: const Color(0xFF60A5FA),
              ),
              _InfoRow(
                icon: Icons.alternate_email_rounded,
                label: 'Email',
                value: email_,
                color: const Color(0xFF8B5CF6),
              ),
              _InfoRow(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: phone_,
                color: const Color(0xFF10B981),
              ),
              _InfoRow(
                icon: Icons.cake_outlined,
                label: 'Date of Birth',
                value: dob_,
                color: const Color(0xFFEC4899),
              ),
              _InfoRow(
                icon: Icons.location_city_outlined,
                label: 'City',
                value: city_,
                color: const Color(0xFFF59E0B),
              ),
              _InfoRow(
                icon: Icons.map_outlined,
                label: 'State',
                value: state_,
                color: const Color(0xFF06B6D4),
                isLast: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // EDIT BUTTON
  // ─────────────────────────────────────
  Widget _buildEditButton(BuildContext context) {
    return _AnimatedEditButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => EditProfile(title: 'Edit Profile')),
        );
      },
    );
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
            name_   = jsonDecode(response.body)['name'];
            dob_    = jsonDecode(response.body)['dob'];
            gender_ = jsonDecode(response.body)['gender'];
            email_  = jsonDecode(response.body)['email'];
            phone_  = jsonDecode(response.body)['phoneno'];
            state_  = jsonDecode(response.body)['state'];
            city_   = jsonDecode(response.body)['city'];
            photo_  = img + jsonDecode(response.body)['photo'];
            _loading = false;
          });
        } else {
          Fluttertoast.showToast(msg: 'Not Found');
          setState(() => _loading = false);
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
        setState(() => _loading = false);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      setState(() => _loading = false);
    }
  }
}

// ─────────────────────────────────────────────
// ── Info Row ──
// ─────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isLast;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  color: color.withOpacity(0.15),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.4),
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value.isNotEmpty ? value : '—',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: value.isNotEmpty
                              ? Colors.white.withOpacity(0.9)
                              : Colors.white.withOpacity(0.3)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(
              color: Colors.white.withOpacity(0.07),
              thickness: 1,
              height: 0),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// ── Badge ──
// ─────────────────────────────────────────────
class _Badge extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _Badge(
      {required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withOpacity(0.12),
        border: Border.all(color: color.withOpacity(0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Animated Edit Button ──
// ─────────────────────────────────────────────
class _AnimatedEditButton extends StatefulWidget {
  final VoidCallback onPressed;
  const _AnimatedEditButton({required this.onPressed});

  @override
  State<_AnimatedEditButton> createState() => _AnimatedEditButtonState();
}

class _AnimatedEditButtonState extends State<_AnimatedEditButton>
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
        builder: (_, child) =>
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
                    Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Edit Profile',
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
      gradient: RadialGradient(
          colors: [color.withOpacity(opacity), color.withOpacity(0)]),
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