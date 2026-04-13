// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/loginpage.dart';
// import 'package:streamlined/userhome.dart';
//
// import 'main.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: ChangePassword(title: 'Login'),
//   ));
// }
//
// class ChangePassword extends StatefulWidget {
//   const ChangePassword({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ChangePassword> createState() => _ChangePasswordState();
// }
//
// class _ChangePasswordState extends State<ChangePassword> {
//   final TextEditingController _currenttextController = TextEditingController();
//   final TextEditingController _newtextController = TextEditingController();
//   final TextEditingController _confirmtextController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//         onWillPop: () async {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const UserHome()),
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
//                         'Change Password',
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
//                       const Text("Current Password",
//                           style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       const SizedBox(height: 10),
//
//                       TextField(
//                         controller: _currenttextController,
//                         decoration: InputDecoration(
//                           hintText: "••••••••",
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(8),
//                               borderSide: BorderSide.none),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//
//                       const Text("New Password",
//                           style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       const SizedBox(height: 10),
//                       TextField(
//                         controller: _newtextController,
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
//
//                      const Text("Confirm Password",
//                           style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       const SizedBox(height: 10),
//                       TextField(
//                         controller: _confirmtextController,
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
//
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
//                           child: const Text("Submit",
//                               style: TextStyle(color: Colors.white, fontSize: 16)),
//                         ),
//                       ),
//
//                       const SizedBox(height: 10),
//
//
//
//
//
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
//     String current = _currenttextController.text;
//     String newpass = _newtextController.text;
//     String confirm = _confirmtextController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//
//     final urls = Uri.parse('$url/appchangepassword/');
//     try {
//       final response = await http.post(urls, body: {
//         'lid':lid,
//         'current': current,
//         'new': newpass,
//         'confirm': confirm,
//       });
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         Fluttertoast.showToast(msg: 'Password Changed Successfully');
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => MyLoginPagee(title: '')),
//         );
//
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
// }

import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/loginpage.dart';
import 'package:streamlined/userhome.dart';

import 'main.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ChangePassword(title: 'Login'),
  ));
}

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key, required this.title});
  final String title;

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword>
    with TickerProviderStateMixin {
  final TextEditingController _currenttextController = TextEditingController();
  final TextEditingController _newtextController = TextEditingController();
  final TextEditingController _confirmtextController = TextEditingController();

  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;

  // ── Validation state ──
  String? _currentPassError;     // set by server response
  String? _confirmPassError;     // set when new != confirm
  bool _isLoading = false;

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

    // Live confirm-match listener
    _newtextController.addListener(_validateConfirm);
    _confirmtextController.addListener(_validateConfirm);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entryController.dispose();
    _newtextController.removeListener(_validateConfirm);
    _confirmtextController.removeListener(_validateConfirm);
    _currenttextController.dispose();
    _newtextController.dispose();
    _confirmtextController.dispose();
    super.dispose();
  }

  // ── Live confirm-match validation ──
  void _validateConfirm() {
    final newPass = _newtextController.text;
    final confirm = _confirmtextController.text;

    if (confirm.isEmpty) {
      if (_confirmPassError != null) {
        setState(() => _confirmPassError = null);
      }
      return;
    }

    if (newPass != confirm) {
      if (_confirmPassError != 'Passwords do not match') {
        setState(() => _confirmPassError = 'Passwords do not match');
      }
    } else {
      if (_confirmPassError != null) {
        setState(() => _confirmPassError = null);
      }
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
              builder: (context, _) => Stack(
                children: [
                  Positioned(
                    top: 60 + _floatAnimation.value,
                    right: -60,
                    child: _GlowOrb(
                        size: 220,
                        color: const Color(0xFFF59E0B),
                        opacity: 0.18),
                  ),
                  Positioned(
                    bottom: 100 - _floatAnimation.value,
                    left: -80,
                    child: _GlowOrb(
                        size: 270,
                        color: const Color(0xFF8B5CF6),
                        opacity: 0.18),
                  ),
                  Positioned(
                    top: 220 - _floatAnimation.value * 0.5,
                    left: 20,
                    child: _GlowOrb(
                        size: 110,
                        color: const Color(0xFF3B6EFF),
                        opacity: 0.14),
                  ),
                ],
              ),
            ),

            // ── Floating Particles ──
            const _ParticleField(),

            // ── Content ──
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 36),

                    // ── Header ──
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, _floatAnimation.value * 0.5),
                        child: child,
                      ),
                      child: _buildHeader(),
                    ),

                    const SizedBox(height: 32),

                    // ── Glass Card ──
                    FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: _buildCard(),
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

  // ─────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────
  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 82,
          height: 82,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF59E0B).withOpacity(0.55),
                blurRadius: 32,
                spreadRadius: 3,
                offset: const Offset(0, 8),
              ),
            ],
            border: Border.all(
                color: Colors.white.withOpacity(0.18), width: 1.5),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Positioned(
                  top: 0, left: 0, right: 0,
                  height: 41,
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
                const Center(
                  child: Icon(Icons.lock_reset_rounded,
                      color: Colors.white, size: 36),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Change Password',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Keep your account secure',
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.45),
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // GLASS CARD
  // ─────────────────────────────────────
  Widget _buildCard() {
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
              color: Colors.white.withOpacity(0.18), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 40,
              spreadRadius: -5,
              offset: const Offset(0, 20),
            ),
            BoxShadow(
              color: const Color(0xFFF59E0B).withOpacity(0.08),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Current Password ──
                _buildFieldLabel('Current Password'),
                const SizedBox(height: 8),
                _buildGlassField(
                  controller: _currenttextController,
                  hint: '••••••••',
                  icon: Icons.lock_outline_rounded,
                  obscureText: !_showCurrent,
                  errorText: _currentPassError,
                  onChanged: (_) {
                    // Clear server-side error when user starts retyping
                    if (_currentPassError != null) {
                      setState(() => _currentPassError = null);
                    }
                  },
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showCurrent
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF1E293B).withOpacity(0.5),
                      size: 20,
                    ),
                    onPressed: () =>
                        setState(() => _showCurrent = !_showCurrent),
                  ),
                ),

                const SizedBox(height: 22),

                // ── Divider ──
                _buildDividerLabel('NEW CREDENTIALS'),
                const SizedBox(height: 22),

                // ── New Password ──
                _buildFieldLabel('New Password'),
                const SizedBox(height: 8),
                _buildGlassField(
                  controller: _newtextController,
                  hint: '••••••••',
                  icon: Icons.lock_open_rounded,
                  obscureText: !_showNew,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showNew
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF1E293B).withOpacity(0.5),
                      size: 20,
                    ),
                    onPressed: () => setState(() => _showNew = !_showNew),
                  ),
                ),

                const SizedBox(height: 20),

                // ── Confirm Password ──
                _buildFieldLabel('Confirm New Password'),
                const SizedBox(height: 8),
                _buildGlassField(
                  controller: _confirmtextController,
                  hint: '••••••••',
                  icon: Icons.check_circle_outline_rounded,
                  obscureText: !_showConfirm,
                  errorText: _confirmPassError,
                  // Show green check when matching
                  suffixIcon: _confirmtextController.text.isNotEmpty &&
                      _confirmPassError == null
                      ? const Icon(Icons.check_circle_rounded,
                      color: Color(0xFF4ADE80), size: 20)
                      : IconButton(
                    icon: Icon(
                      _showConfirm
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF1E293B).withOpacity(0.5),
                      size: 20,
                    ),
                    onPressed: () =>
                        setState(() => _showConfirm = !_showConfirm),
                  ),
                ),

                const SizedBox(height: 32),

                // ── Submit Button ──
                _AnimatedSubmitButton(
                  onPressed: _isLoading ? null : _send_data,
                  isLoading: _isLoading,
                ),

                const SizedBox(height: 16),

                // ── Back ──
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const UserHome()),
                    ),
                    child: Text(
                      '← Back to Home',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // HELPERS
  // ─────────────────────────────────────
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

  Widget _buildDividerLabel(String label) {
    return Row(
      children: [
        Expanded(
            child: Divider(
                color: Colors.white.withOpacity(0.12), thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 10,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
            child: Divider(
                color: Colors.white.withOpacity(0.12), thickness: 1)),
      ],
    );
  }

  Widget _buildGlassField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    String? errorText,
    ValueChanged<String>? onChanged,
  }) {
    final hasError = errorText != null && errorText.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white.withOpacity(0.88),
            border: Border.all(
              color: hasError
                  ? const Color(0xFFEF4444)
                  : Colors.white.withOpacity(0.6),
              width: hasError ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: hasError
                    ? const Color(0xFFEF4444).withOpacity(0.2)
                    : Colors.black.withOpacity(0.12),
                blurRadius: hasError ? 14 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            onChanged: onChanged,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                  color: const Color(0xFF1E293B).withOpacity(0.4),
                  fontSize: 14),
              prefixIcon: Icon(
                icon,
                color: hasError
                    ? const Color(0xFFEF4444).withOpacity(0.7)
                    : const Color(0xFF1E293B).withOpacity(0.5),
                size: 20,
              ),
              suffixIcon: suffixIcon,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
            ),
          ),
        ),

        // ── Inline error message ──
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          child: hasError
              ? Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Row(
              children: [
                const Icon(Icons.error_outline_rounded,
                    color: Color(0xFFEF4444), size: 14),
                const SizedBox(width: 5),
                Text(
                  errorText!,
                  style: const TextStyle(
                    color: Color(0xFFEF4444),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // SEND DATA  (original logic + validation layer)
  // ─────────────────────────────────────
  void _send_data() async {
    final current = _currenttextController.text.trim();
    final newpass = _newtextController.text;
    final confirm = _confirmtextController.text;

    // ── Client-side: new vs confirm match ──
    if (newpass != confirm) {
      setState(() => _confirmPassError = 'Passwords do not match');
      return;
    }

    // ── Client-side: empty check ──
    if (current.isEmpty || newpass.isEmpty || confirm.isEmpty) {
      Fluttertoast.showToast(msg: 'Please fill all fields');
      return;
    }

    setState(() {
      _isLoading = true;
      _currentPassError = null;
      _confirmPassError = null;
    });

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    final urls = Uri.parse('$url/appchangepassword/');
    try {
      final response = await http.post(urls, body: {
        'lid': lid,
        'current': current,
        'new': newpass,
        'confirm': confirm,
      });

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final status = body['status'];

        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Password Changed Successfully');
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => MyLoginPagee(title: '')),
          );
        } else if (status == 'invalid_current' ||
            status == 'wrong_password' ||
            status == 'error') {
          // ── Server says current password is wrong ──
          setState(() {
            _currentPassError = 'Current password is incorrect';
          });
        } else {
          Fluttertoast.showToast(
              msg: body['message'] ?? 'Current password is incorrect');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }
}

// ─────────────────────────────────────────────
// ── Animated Submit Button ──
// ─────────────────────────────────────────────
class _AnimatedSubmitButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const _AnimatedSubmitButton({
    required this.onPressed,
    this.isLoading = false,
  });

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
                // 3D top shine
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
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                      : const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle_rounded,
                          color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Update Password',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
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
    AnimationController(vsync: this, duration: const Duration(seconds: 6))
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
