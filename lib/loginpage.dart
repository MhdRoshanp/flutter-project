//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/signup.dart';
// import 'package:streamlined/userhome.dart';
//
// import 'ForgotPassword.dart';
// import 'main.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: MyLoginPagee(title: 'Login'),
//   ));
// }
//
// class MyLoginPagee extends StatefulWidget {
//   const MyLoginPagee({super.key, required this.title});
//   final String title;
//
//   @override
//   State<MyLoginPagee> createState() => _MyLoginPageeState();
// }
//
// class _MyLoginPageeState extends State<MyLoginPagee> {
//   final TextEditingController _usernametextController = TextEditingController();
//   final TextEditingController _passwordtextController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//         onWillPop: () async {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const MyHomePage(title: '',)),
//           );
//           return false; // Prevent default pop
//         },
//         child:Scaffold(
//           backgroundColor: const Color(0xFFEFF3FF), // Light blue background
//           body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 // Top Shape and Logo
//                 Stack(
//                   children: [
//                     Container(
//                       height: 180,
//                       decoration: const BoxDecoration(
//                         color: Color(0xFF0047AB),
//                         borderRadius:
//                         BorderRadius.only(bottomLeft: Radius.circular(80)),
//                       ),
//                     ),
//                     const Positioned(
//                       top: 100,
//                       left: 20,
//                       child: Text(
//                         'Smart Billing',
//                         style: TextStyle(
//                             fontSize: 32,
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 40),
//
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text("Email id",
//                           style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       const SizedBox(height: 10),
//                       TextField(
//                         controller: _usernametextController,
//                         decoration: InputDecoration(
//                           hintText: "Enter your email",
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                               borderSide: BorderSide.none),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       const Text("Password",
//                           style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       const SizedBox(height: 10),
//                       TextField(
//                         controller: _passwordtextController,
//                         obscureText: true,
//                         decoration: InputDecoration(
//                           hintText: "••••••••",
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                               borderSide: BorderSide.none),
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//
//                       // Login Button
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: _send_data,
//                           style: ElevatedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             backgroundColor: Colors.orange,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12)),
//                           ),
//                           child: const Text("Login",
//                               style: TextStyle(color: Colors.white, fontSize: 16)),
//                         ),
//                       ),
//
//                       const SizedBox(height: 10),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: TextButton(
//                           onPressed: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword(title: '',)));
//                           },
//                           child: const Text("Forgot Password ?",
//                               style: TextStyle(color: Colors.black87)),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//
//                       // Divider
//                       Row(children: const <Widget>[
//                         Expanded(child: Divider()),
//                         Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 8),
//                           child: Text("or"),
//                         ),
//                         Expanded(child: Divider()),
//                       ]),
//                       const SizedBox(height: 20),
//
//
//
//                       // Register Prompt
//                       Row(
//                         // Navigator.push(context, MaterialPageRoute(builder: context)=SignUp());
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children:  [
//                           Text("Don't have an account? ",
//                               style: TextStyle(color: Colors.black87)),
//                           TextButton(onPressed: (){
//                             Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUp(title: '',)));
//                           }, child: Text('register'))
//
//                         ],
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ));
//   }
//
//   void _send_data() async {
//     String uname = _usernametextController.text;
//     String password = _passwordtextController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//
//     final urls = Uri.parse('$url/user_login/');
//     try {
//       final response = await http.post(urls, body: {
//         'username': uname.toString(),
//         'password': password.toString(),
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String lid = jsonDecode(response.body)['lid'];
//           sh.setString("lid", lid);
//
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => UserHome()),
//           );
//         }
//         else {
//
//     Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
// }
//

import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/signup.dart';
import 'package:streamlined/userhome.dart';

import 'ForgotPassword.dart';
import 'main.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyLoginPagee(title: 'Login'),
  ));
}

class MyLoginPagee extends StatefulWidget {
  const MyLoginPagee({super.key, required this.title});
  final String title;

  @override
  State<MyLoginPagee> createState() => _MyLoginPageeState();
}

class _MyLoginPageeState extends State<MyLoginPagee>
    with TickerProviderStateMixin {
  final TextEditingController _usernametextController = TextEditingController();
  final TextEditingController _passwordtextController = TextEditingController();

  late AnimationController _floatController;
  late AnimationController _shimmerController;
  late AnimationController _entryController;

  late Animation<double> _floatAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideIn;

  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _floatAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _shimmerAnimation = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _slideIn = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
      ),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    _shimmerController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const MyHomePage(title: '')),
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
                      top: 60 + _floatAnimation.value,
                      right: -60,
                      child: _GlowOrb(
                        size: 220,
                        color: const Color(0xFF3B6EFF),
                        opacity: 0.25,
                      ),
                    ),
                    Positioned(
                      bottom: 100 - _floatAnimation.value,
                      left: -80,
                      child: _GlowOrb(
                        size: 280,
                        color: const Color(0xFF8B5CF6),
                        opacity: 0.2,
                      ),
                    ),
                    Positioned(
                      top: 200 - _floatAnimation.value * 0.5,
                      left: 20,
                      child: _GlowOrb(
                        size: 100,
                        color: const Color(0xFF06B6D4),
                        opacity: 0.15,
                      ),
                    ),
                  ],
                );
              },
            ),

            // ── Floating Particles ──
            const _ParticleField(),

            // ── Main Content ──
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // ── 3D Logo Card ──
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatAnimation.value * 0.6),
                          child: child,
                        );
                      },
                      child: _buildLogoSection(),
                    ),

                    const SizedBox(height: 32),

                    // ── Glass Form Card ──
                    FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: _buildGlassCard(context),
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

  Widget _buildLogoSection() {
    return Column(
      children: [
        // ── ServiQ SVG Logo ──
        AnimatedBuilder(
          animation: _floatAnimation,
          builder: (context, child) => child!,
          child: Container(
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
                  color: const Color(0xFF3B6EFF).withOpacity(0.65),
                  blurRadius: 36,
                  spreadRadius: 4,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: const Color(0xFF8B5CF6).withOpacity(0.3),
                  blurRadius: 60,
                  spreadRadius: -4,
                  offset: const Offset(0, 16),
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
                  // Inner top-shine for 3D depth
                  Positioned(
                    top: 0, left: 0, right: 0,
                    height: 45,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withOpacity(0.22),
                            Colors.white.withOpacity(0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // ServiQ "SQ" custom SVG mark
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
        ),

        const SizedBox(height: 18),

        // App Name with shimmer
        AnimatedBuilder(
          animation: _shimmerAnimation,
          builder: (context, child) {
            return ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: const [
                  Color(0xFFFFFFFF),
                  Color(0xFF3B6EFF),
                  Color(0xFF8B5CF6),
                  Color(0xFF06B6D4),
                  Color(0xFFFFFFFF),
                ],
                stops: [
                  (_shimmerAnimation.value - 1).clamp(0.0, 1.0),
                  (_shimmerAnimation.value - 0.5).clamp(0.0, 1.0),
                  _shimmerAnimation.value.clamp(0.0, 1.0),
                  (_shimmerAnimation.value + 0.5).clamp(0.0, 1.0),
                  (_shimmerAnimation.value + 1.0).clamp(0.0, 1.0),
                ],
              ).createShader(bounds),
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Servi',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    TextSpan(
                      text: 'Q',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF60A5FA),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Text(
          'Streamlined · Intelligent · Fast',
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.45),
            letterSpacing: 2.5,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildGlassCard(BuildContext context) {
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
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Text
                Text(
                  'Welcome back',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.white.withOpacity(0.95),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign in to your account',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.45),
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 30),

                // ── Email Field ──
                _buildFieldLabel('Email Address'),
                const SizedBox(height: 8),
                _GlassTextField(
                  controller: _usernametextController,
                  hintText: 'Enter your email',
                  icon: Icons.alternate_email_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),

                // ── Password Field ──
                _buildFieldLabel('Password'),
                const SizedBox(height: 8),
                _GlassTextField(
                  controller: _passwordtextController,
                  hintText: '••••••••',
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
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgotPassword(title: ''),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: const Color(0xFF60A5FA),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // ── Login Button ──
                _AnimatedLoginButton(onPressed: _send_data),

                const SizedBox(height: 24),

                // ── Divider ──
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.white.withOpacity(0.15),
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'or',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.35),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.white.withOpacity(0.15),
                        thickness: 1,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ── Register Prompt ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?  ",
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
                            builder: (context) => SignUp(title: ''),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
                          ),
                        ),
                        child: const Text(
                          'Register',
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
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        color: Colors.white.withOpacity(0.7),
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }

  void _send_data() async {
    String uname = _usernametextController.text;
    String password = _passwordtextController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();

    final urls = Uri.parse('$url/user_login/');
    try {
      final response = await http.post(urls, body: {
        'username': uname.toString(),
        'password': password.toString(),
      });
      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String lid = jsonDecode(response.body)['lid'];
          sh.setString("lid", lid);

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UserHome()),
          );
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
}

// ─────────────────────────────────────────────
// ── Supporting Widgets ──
// ─────────────────────────────────────────────

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;

  const _GlowOrb({
    required this.size,
    required this.color,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(opacity),
            color.withOpacity(0),
          ],
        ),
      ),
    );
  }
}

// ── Glass TextField ──
class _GlassTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;

  const _GlassTextField({
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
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
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

// ── Animated Login Button ──
class _AnimatedLoginButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _AnimatedLoginButton({required this.onPressed});

  @override
  State<_AnimatedLoginButton> createState() => _AnimatedLoginButtonState();
}

class _AnimatedLoginButtonState extends State<_AnimatedLoginButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnim.value,
            child: child,
          );
        },
        child: Container(
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF8C00),
                Color(0xFFFF5500),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B00).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: -2,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: const Color(0xFFFF8C00).withOpacity(0.2),
                blurRadius: 40,
                spreadRadius: -5,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Inner highlight (3D top shine)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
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
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 18,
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

// ── Floating Particle Field ──
class _ParticleField extends StatefulWidget {
  const _ParticleField();

  @override
  State<_ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<_ParticleField>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = List.generate(
    18,
        (i) => _Particle(seed: i),
  );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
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
      builder: (context, _) {
        return CustomPaint(
          painter: _ParticlePainter(_particles, _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  final double x;
  final double y;
  final double size;
  final double speed;
  final double opacity;

  _Particle({required int seed})
      : x = (seed * 137.508) % 1.0,
        y = (seed * 73.291) % 1.0,
        size = 1.5 + (seed % 3),
        speed = 0.3 + (seed % 5) * 0.1,
        opacity = 0.2 + (seed % 4) * 0.1;
}

// ── ServiQ Queue/Token Logo Painter ──
// Depicts a stylised queue: 3 person-tokens in a flowing line
// converging into a glowing ticket/token at the front.
class _ServiQLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // ── Gradient shaders ──
    final cyanPaint = Paint()
      ..color = const Color(0xFF06B6D4)
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final accentPaint = Paint()
      ..color = const Color(0xFF60A5FA)
      ..style = PaintingStyle.fill;

    // ─────────────────────────────────────
    // 3 queue person tokens (right side) — circles + body arcs
    // Person sizes decrease to show depth/perspective
    final persons = [
      // {cx, cy, r, opacity}  — back to front
      [0.78, 0.30, 0.055, 0.45],
      [0.78, 0.52, 0.065, 0.65],
      [0.78, 0.74, 0.075, 0.90],
    ];

    for (int i = 0; i < persons.length; i++) {
      final cx = persons[i][0] * w;
      final cy = persons[i][1] * h;
      final r = persons[i][2] * w;
      final op = persons[i][3];

      // Head
      canvas.drawCircle(
        Offset(cx, cy),
        r,
        Paint()
          ..color = Colors.white.withOpacity(op)
          ..style = PaintingStyle.fill,
      );

      // Body arc (shoulders)
      final bodyPaint = Paint()
        ..color = Colors.white.withOpacity(op * 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 1.6
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCenter(
            center: Offset(cx, cy + r * 3.2),
            width: r * 3.4,
            height: r * 2.2),
        math.pi,
        math.pi,
        false,
        bodyPaint,
      );
    }

    // ─────────────────────────────────────
    // Queue line (dashed horizontal connector from persons to token)
    final dashCount = 5;
    final lineY = h * 0.50;
    final lineStartX = w * 0.20;
    final lineEndX = w * 0.68;
    final dashLen = (lineEndX - lineStartX) / (dashCount * 2 - 1);

    for (int i = 0; i < dashCount; i++) {
      final x = lineStartX + i * dashLen * 2;
      canvas.drawLine(
        Offset(x, lineY),
        Offset(x + dashLen * 0.85, lineY),
        linePaint,
      );
    }

    // Arrow head pointing left (toward token)
    final arrowPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final arrowPath = Path()
      ..moveTo(w * 0.24, lineY - h * 0.04)
      ..lineTo(w * 0.19, lineY)
      ..lineTo(w * 0.24, lineY + h * 0.04);
    canvas.drawPath(arrowPath, arrowPaint);

    // ─────────────────────────────────────
    // Front TOKEN — hexagonal ticket shape
    final tokenCX = w * 0.24;
    final tokenCY = h * 0.50;
    final tokenR = w * 0.155;

    // Outer glow ring
    canvas.drawCircle(
      Offset(tokenCX, tokenCY),
      tokenR * 1.55,
      Paint()
        ..color = const Color(0xFF06B6D4).withOpacity(0.18)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      Offset(tokenCX, tokenCY),
      tokenR * 1.28,
      Paint()
        ..color = const Color(0xFF06B6D4).withOpacity(0.28)
        ..style = PaintingStyle.fill,
    );

    // Hexagon token body
    final hexPath = Path();
    for (int i = 0; i < 6; i++) {
      final angle = math.pi / 6 + i * math.pi / 3;
      final px = tokenCX + tokenR * math.cos(angle);
      final py = tokenCY + tokenR * math.sin(angle);
      if (i == 0) {
        hexPath.moveTo(px, py);
      } else {
        hexPath.lineTo(px, py);
      }
    }
    hexPath.close();

    // Hex gradient fill via shader
    final hexGradient = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF06B6D4), Color(0xFF2563EB)],
      ).createShader(Rect.fromCenter(
          center: Offset(tokenCX, tokenCY),
          width: tokenR * 2,
          height: tokenR * 2))
      ..style = PaintingStyle.fill;

    canvas.drawPath(hexPath, hexGradient);

    // Hex border
    canvas.drawPath(
      hexPath,
      Paint()
        ..color = Colors.white.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Inner shine on hex top
    canvas.drawArc(
      Rect.fromCenter(
          center: Offset(tokenCX, tokenCY - tokenR * 0.15),
          width: tokenR * 1.1,
          height: tokenR * 0.7),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = Colors.white.withOpacity(0.22)
        ..style = PaintingStyle.fill,
    );

    // Number "1" inside hex — first in queue
    final tp = TextPainter(
      text: const TextSpan(
        text: '1',
        style: TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w900,
          letterSpacing: 0,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(
      canvas,
      Offset(tokenCX - tp.width / 2, tokenCY - tp.height / 2),
    );

    // ─────────────────────────────────────
    // Small tick/checkmark above token — "served"
    final tickPaint = Paint()
      ..color = const Color(0xFF4ADE80)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final tickPath = Path()
      ..moveTo(tokenCX - w * 0.035, tokenCY - tokenR * 1.55)
      ..lineTo(tokenCX - w * 0.005, tokenCY - tokenR * 1.28)
      ..lineTo(tokenCX + w * 0.055, tokenCY - tokenR * 1.72);
    canvas.drawPath(tickPath, tickPaint);

    // Green dot next to tick
    canvas.drawCircle(
      Offset(tokenCX + w * 0.075, tokenCY - tokenR * 1.52),
      w * 0.025,
      Paint()..color = const Color(0xFF4ADE80),
    );
  }

  @override
  bool shouldRepaint(_ServiQLogoPainter oldDelegate) => false;
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _ParticlePainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final y = (p.y + progress * p.speed) % 1.0;
      final paint = Paint()
        ..color = Colors.white.withOpacity(p.opacity)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(p.x * size.width, y * size.height),
        p.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter oldDelegate) => true;
}