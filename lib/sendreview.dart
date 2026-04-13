//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/userhome.dart';
//
// void main() {
//   runApp(SendReview(title: ''));
// }
//
// class SendReview extends StatefulWidget {
//   const SendReview({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<SendReview> createState() => _SendReviewState();
// }
//
// class _SendReviewState extends State<SendReview> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _reviewController = TextEditingController();
//   double _rating = 0.0;
//
//   Future<void> _sendData() async {
//     String review = _reviewController.text;
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid') ?? '';
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/sent_appreview/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['lid'] = lid;
//     request.fields['rating'] = _rating.toString();
//     request.fields['review'] = review;
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Rating submitted successfully.");
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context) => const UserHome()),
//         );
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
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Rate Your Experience",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // ⭐ Star Rating
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(5, (index) {
//                     int starIndex = index + 1;
//                     return IconButton(
//                       onPressed: () {
//                         setState(() {
//                           _rating = starIndex.toDouble();
//                         });
//                       },
//                       icon: Icon(
//                         Icons.star,
//                         size: 40,
//                         color: _rating >= starIndex ? Colors.amber : Colors.grey,
//                       ),
//                     );
//                   }),
//                 ),
//
//                 const SizedBox(height: 10),
//                 Text(
//                   _rating == 0
//                       ? "No rating selected"
//                       : "You selected $_rating ★",
//                   style: const TextStyle(fontSize: 16),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // 💬 Review Text Field
//                 TextFormField(
//                   controller: _reviewController,
//                   maxLines: 3,
//                   decoration: const InputDecoration(
//                     labelText: 'Write a Review',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Review is required';
//                     }
//                     return null;
//                   },
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // 🔘 Submit Button
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       if (_rating == 0) {
//                         Fluttertoast.showToast(
//                             msg: "Please select a star rating.");
//                         return;
//                       }
//                       _sendData();
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => UserHome()),
//                       );
//                     } else {
//                       Fluttertoast.showToast(
//                           msg: "Please fix errors in the form.");
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                   child: const Text("Submit"),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/userhome.dart';

void main() {
  runApp(SendReview(title: ''));
}

class SendReview extends StatefulWidget {
  const SendReview({super.key, required this.title});
  final String title;

  @override
  State<SendReview> createState() => _SendReviewState();
}

class _SendReviewState extends State<SendReview>
    with TickerProviderStateMixin {

  final GlobalKey<FormState> _formKey     = GlobalKey<FormState>();
  final TextEditingController _reviewController = TextEditingController();

  double _rating    = 0.0;
  bool   _isLoading = false;
  int    _charCount = 0;

  // ── Animations ──
  late AnimationController _floatController;
  late AnimationController _entryController;
  late AnimationController _starController;
  late Animation<double>   _floatAnimation;
  late Animation<double>   _fadeIn;
  late Animation<Offset>   _slideIn;
  late Animation<double>   _starPop;

  static const List<String> _ratingLabels = [
    '',
    'Poor 😞',
    'Fair 😐',
    'Good 🙂',
    'Great 😊',
    'Excellent 🤩',
  ];

  static const List<Color> _ratingColors = [
    Colors.transparent,
    Color(0xFFEF4444),
    Color(0xFFF97316),
    Color(0xFFF59E0B),
    Color(0xFF84CC16),
    Color(0xFF10B981),
  ];

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _starController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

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

    _starPop = Tween<double>(begin: 1.0, end: 1.25).animate(
      CurvedAnimation(parent: _starController, curve: Curves.elasticOut),
    );

    _reviewController.addListener(() {
      setState(() => _charCount = _reviewController.text.length);
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entryController.dispose();
    _starController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  void _setRating(double r) {
    setState(() => _rating = r);
    _starController.forward(from: 0);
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
              builder: (_, __) => Stack(children: [
                Positioned(
                  top: 50 + _floatAnimation.value,
                  right: -70,
                  child: _GlowOrb(
                      size: 230,
                      color: const Color(0xFFF59E0B),
                      opacity: 0.20),
                ),
                Positioned(
                  bottom: 100 - _floatAnimation.value,
                  left: -80,
                  child: _GlowOrb(
                      size: 260,
                      color: const Color(0xFF8B5CF6),
                      opacity: 0.16),
                ),
                Positioned(
                  top: 240 - _floatAnimation.value * 0.4,
                  left: 10,
                  child: _GlowOrb(
                      size: 110,
                      color: const Color(0xFF3B6EFF),
                      opacity: 0.12),
                ),
              ]),
            ),

            // ── Particles ──
            const _ParticleField(),

            // ── Content ──
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // ── Top Bar ──
                    _buildTopBar(context),

                    const SizedBox(height: 28),

                    // ── Header icon (floating) ──
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (_, child) => Transform.translate(
                        offset: Offset(0, _floatAnimation.value * 0.45),
                        child: child,
                      ),
                      child: _buildHeaderIcon(),
                    ),

                    const SizedBox(height: 30),

                    // ── Card ──
                    FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideIn,
                        child: _buildCard(context),
                      ),
                    ),

                    const SizedBox(height: 36),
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
  // TOP BAR
  // ─────────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const UserHome()),
            ),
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
                  text: 'Send ',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              TextSpan(
                  text: 'Review',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF59E0B))),
            ]),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────
  // HEADER ICON
  // ─────────────────────────────────────
  Widget _buildHeaderIcon() {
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
              colors: [Color(0xFFF59E0B), Color(0xFFF97316)],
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
                  child: Icon(Icons.star_rounded,
                      color: Colors.white, size: 38),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Rate Your Experience',
          style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.3),
        ),
        const SizedBox(height: 6),
        Text(
          'Your feedback helps us improve',
          style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.4),
              letterSpacing: 1.6),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // GLASS CARD
  // ─────────────────────────────────────
  Widget _buildCard(BuildContext context) {
    final ratingColor = _rating > 0
        ? _ratingColors[_rating.toInt()]
        : Colors.white.withOpacity(0.2);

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
                offset: const Offset(0, 20)),
            BoxShadow(
                color: const Color(0xFFF59E0B).withOpacity(0.07),
                blurRadius: 60,
                spreadRadius: -10,
                offset: const Offset(0, 10)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Star Rating Section ──
                Center(
                  child: Column(
                    children: [
                      // Stars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          final starIndex = index + 1;
                          final filled   = _rating >= starIndex;
                          return GestureDetector(
                            onTap: () => _setRating(starIndex.toDouble()),
                            child: AnimatedBuilder(
                              animation: _starPop,
                              builder: (_, child) => Transform.scale(
                                scale: filled &&
                                    _rating == starIndex
                                    ? _starPop.value
                                    : 1.0,
                                child: child,
                              ),
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 4),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: filled
                                        ? const Color(0xFFF59E0B)
                                        .withOpacity(0.15)
                                        : Colors.white.withOpacity(0.05),
                                    border: Border.all(
                                      color: filled
                                          ? const Color(0xFFF59E0B)
                                          .withOpacity(0.5)
                                          : Colors.white.withOpacity(0.1),
                                      width: 1,
                                    ),
                                  ),
                                  child: Icon(
                                    filled
                                        ? Icons.star_rounded
                                        : Icons.star_outline_rounded,
                                    color: filled
                                        ? const Color(0xFFF59E0B)
                                        : Colors.white.withOpacity(0.25),
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 14),

                      // Rating label pill
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 7),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: ratingColor.withOpacity(0.12),
                          border: Border.all(
                              color: ratingColor.withOpacity(0.4), width: 1),
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            _rating == 0
                                ? 'Tap a star to rate'
                                : _ratingLabels[_rating.toInt()],
                            key: ValueKey(_rating),
                            style: TextStyle(
                              color: _rating == 0
                                  ? Colors.white.withOpacity(0.3)
                                  : ratingColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ── Divider ──
                Row(
                  children: [
                    Expanded(
                        child: Divider(
                            color: Colors.white.withOpacity(0.1),
                            thickness: 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('YOUR REVIEW',
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white.withOpacity(0.28),
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w600)),
                    ),
                    Expanded(
                        child: Divider(
                            color: Colors.white.withOpacity(0.1),
                            thickness: 1)),
                  ],
                ),

                const SizedBox(height: 18),

                // ── Review Text Area ──
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white.withOpacity(0.88),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.6), width: 1),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 10,
                          offset: const Offset(0, 4)),
                    ],
                  ),
                  child: TextFormField(
                    controller: _reviewController,
                    maxLines: 5,
                    minLines: 5,
                    style: const TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.6),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Review is required';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText:
                      'Share your experience with ServiQ...\n\nWhat did you like or dislike?',
                      hintStyle: TextStyle(
                          color: const Color(0xFF1E293B).withOpacity(0.35),
                          fontSize: 13,
                          height: 1.6),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),
                ),

                // ── Char counter ──
                Padding(
                  padding: const EdgeInsets.only(top: 6, right: 2),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '$_charCount characters',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.28),
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // ── Submit Button ──
                _AnimatedSubmitButton(
                  isLoading: _isLoading,
                  onPressed: _isLoading ? null : _onSubmit,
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
                          color: Colors.white.withOpacity(0.35),
                          fontSize: 13,
                          fontWeight: FontWeight.w500),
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
  // SUBMIT (original logic — unchanged)
  // ─────────────────────────────────────
  void _onSubmit() {
    if (_rating == 0) {
      Fluttertoast.showToast(msg: "Please select a star rating.");
      return;
    }
    if (_formKey.currentState!.validate()) {
      _sendData();
    } else {
      Fluttertoast.showToast(msg: "Please fix errors in the form.");
    }
  }

  Future<void> _sendData() async {
    setState(() => _isLoading = true);

    String review = _reviewController.text;
    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid') ?? '';

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      setState(() => _isLoading = false);
      return;
    }

    final uri = Uri.parse('$url/sent_appreview/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid']    = lid!;
    request.fields['rating'] = _rating.toString();
    request.fields['review'] = review;

    try {
      var response = await request.send();
      var respStr  = await response.stream.bytesToString();
      var data     = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(msg: "Rating submitted successfully.");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const UserHome()),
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
                colors: [Color(0xFFF59E0B), Color(0xFFF97316)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF59E0B).withOpacity(0.5),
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
                          Colors.white.withOpacity(0.22),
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
                      Icon(Icons.star_rounded,
                          color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Submit Review',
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