// import 'package:flutter/material.dart';
// import 'package:streamlined/loginpage.dart';
// import 'package:streamlined/sendreview.dart';
// import 'package:streamlined/viewBusiness.dart';
// import 'package:streamlined/viewComplaintReply.dart';
// import 'package:streamlined/viewServiceStations.dart';
// import 'package:streamlined/viewprofile.dart';
// import 'package:streamlined/viewFreeSlots.dart';
//
// import 'ViewCancelledBooking.dart';
// import 'ViewMyBookings.dart';
// import 'changepassword.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: UserHome(),
//   ));
// }
//
// class UserHome extends StatefulWidget {
//   const UserHome({super.key});
//
//   @override
//   State<UserHome> createState() => _UserHomeState();
// }
//
// class _UserHomeState extends State<UserHome> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // drawer: const Drawer(
//       //   child: DrawerContent(),
//       // ),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black87),
//         // actions: const [
//         //   Icon(Icons.notifications_none),
//         //   SizedBox(width: 16),
//         // ],
//       ),
//       backgroundColor: const Color(0xFFF5F6FA),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Row(
//               children: [
//                 CircleAvatar(
//                   backgroundImage: AssetImage('assets/user.jpg'),
//                   radius: 25,
//                 ),
//                 SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Hi Admin,',
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     Text(
//                       'What do you want to do today?',
//                       style: TextStyle(color: Colors.black54),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 30),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(''),
//                       SizedBox(height: 6),
//                       Text(
//                         '',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(''),
//                       SizedBox(height: 6),
//                       Text(
//                         '',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 25),
//             const Text(
//               'Quick Actions',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 15),
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 15,
//                 mainAxisSpacing: 15,
//                 children: [
//                   ActionCard(
//                     title: 'View Profile',
//                     color: Colors.pinkAccent,
//                     icon: Icons.verified_user,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ViewProfilePage(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'View Business',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ViewBusiness(title: '')),
//                       );
//                     },
//                   ), ActionCard(
//                     title: 'Complaint',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ViewComplaintReply(title: '')),
//                       );
//                     },
//                   ),
//                   ActionCard(
//                     title: 'Send Review',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => SendReview(title: '')),
//                       );
//                     },
//                   ),ActionCard(
//                     title: 'Change Password',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => ChangePassword(title: '')),
//                       );
//                     },
//                   ),ActionCard(
//                     title: 'View My Bookings',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => MyBookings(title: '')),
//                       );
//                     },
//                   ),ActionCard(
//                     title: 'Cancelled Bookings',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => CancelledBookings(title: '')),
//                       );
//                     },
//                   ),ActionCard(
//                     title: 'Logout',
//                     color: Colors.deepPurple,
//                     icon: Icons.table_view_outlined,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => MyLoginPagee(title: '')),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class ActionCard extends StatelessWidget {
//   final String title;
//   final Color color;
//   final IconData icon;
//   final VoidCallback? onTap; // ADD this
//
//   const ActionCard({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.icon,
//     this.onTap, // ADD this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap, // USE this
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               backgroundColor: color,
//               child: Icon(icon, color: Colors.white),
//             ),
//             const SizedBox(height: 10),
//             Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/loginpage.dart';
import 'package:streamlined/sendreview.dart';
import 'package:streamlined/viewBusiness.dart';
import 'package:streamlined/viewComplaintReply.dart';
import 'package:streamlined/viewprofile.dart';
import 'package:streamlined/changepassword.dart';
import 'package:streamlined/ViewCancelledBooking.dart';
import 'package:streamlined/ViewMyBookings.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: UserHome(),
  ));
}

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> with TickerProviderStateMixin {

  // ── User data ──
  String _userName  = 'User';
  String _userEmail = '';
  String _photoUrl  = '';

  // ── Animations ──
  late AnimationController _floatController;
  late AnimationController _entryController;
  late Animation<double>   _floatAnimation;
  late Animation<double>   _fadeIn;
  late Animation<Offset>   _slideIn;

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

    _floatAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
      ),
    );

    _slideIn = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _loadUserData();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String img = sh.getString('img_url') ?? '';

      final uri = Uri.parse('$url/user_viewprofile/');
      final response = await http.post(uri, body: {'lid': lid});

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            _userName  = data['name']  ?? 'User';
            _userEmail = data['email'] ?? '';
            _photoUrl  = img + (data['photo'] ?? '');
          });
        }
      }
    } catch (_) {}
  }

  List<_ActionItem> get _actions => [
    _ActionItem(
      title: 'View Profile',
      subtitle: 'Personal info',
      icon: Icons.person_rounded,
      gradient: [const Color(0xFFEC4899), const Color(0xFF8B5CF6)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ViewProfilePage(title: ''))),
    ),
    _ActionItem(
      title: 'Businesses',
      subtitle: 'Browse services',
      icon: Icons.storefront_rounded,
      gradient: [const Color(0xFF3B6EFF), const Color(0xFF06B6D4)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ViewBusiness(title: ''))),
    ),
    _ActionItem(
      title: 'My Bookings',
      subtitle: 'Active slots',
      icon: Icons.bookmark_rounded,
      gradient: [const Color(0xFF10B981), const Color(0xFF06B6D4)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => MyBookings(title: ''))),
    ),
    _ActionItem(
      title: 'Cancelled',
      subtitle: 'Past cancels',
      icon: Icons.cancel_rounded,
      gradient: [const Color(0xFFEF4444), const Color(0xFFF97316)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => CancelledBookings(title: ''))),
    ),
    _ActionItem(
      title: 'Complaints',
      subtitle: 'Help & support',
      icon: Icons.report_problem_rounded,
      gradient: [const Color(0xFFF59E0B), const Color(0xFFEF4444)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ViewComplaintReply(title: ''))),
    ),
    _ActionItem(
      title: 'Send Review',
      subtitle: 'Rate experience',
      icon: Icons.star_rounded,
      gradient: [const Color(0xFFF59E0B), const Color(0xFF84CC16)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => SendReview(title: ''))),
    ),
    _ActionItem(
      title: 'Password',
      subtitle: 'Change & secure',
      icon: Icons.lock_rounded,
      gradient: [const Color(0xFF8B5CF6), const Color(0xFF3B6EFF)],
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ChangePassword(title: ''))),
    ),
    _ActionItem(
      title: 'Logout',
      subtitle: 'Sign out safely',
      icon: Icons.logout_rounded,
      gradient: [const Color(0xFF475569), const Color(0xFF334155)],
      onTap: () => Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => MyLoginPagee(title: ''))),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Deep Space Background ──
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.3, -0.6),
                radius: 1.5,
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
                top: 60 + _floatAnimation.value,
                right: -90,
                child: _GlowOrb(size: 300, color: const Color(0xFF8B5CF6), opacity: 0.20),
              ),
              Positioned(
                top: 180 - _floatAnimation.value * 0.5,
                left: -80,
                child: _GlowOrb(size: 220, color: const Color(0xFF3B6EFF), opacity: 0.16),
              ),
              Positioned(
                bottom: 120 + _floatAnimation.value * 0.4,
                right: 20,
                child: _GlowOrb(size: 160, color: const Color(0xFF06B6D4), opacity: 0.12),
              ),
              Positioned(
                bottom: 200 - _floatAnimation.value,
                left: -50,
                child: _GlowOrb(size: 200, color: const Color(0xFFEC4899), opacity: 0.10),
              ),
            ]),
          ),

          // ── Particles ──
          const _ParticleField(),

          // ── Main content ──
          SafeArea(
            child: FadeTransition(
              opacity: _fadeIn,
              child: SlideTransition(
                position: _slideIn,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopBar(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                        child: _buildProfileHero(),
                      ),
                      const SizedBox(height: 28),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: Row(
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
                            const SizedBox(width: 10),
                            const Text(
                              'Quick Actions',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 0.3),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 1.15,
                          ),
                          itemCount: _actions.length,
                          itemBuilder: (ctx, i) =>
                              _ActionCard(item: _actions[i]),
                        ),
                      ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: const TextSpan(children: [
              TextSpan(
                  text: 'Servi',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -0.5)),
              TextSpan(
                  text: 'Q',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF60A5FA),
                      letterSpacing: -0.5)),
            ]),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white.withOpacity(0.09),
              border: Border.all(color: Colors.white.withOpacity(0.14), width: 1),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.notifications_rounded,
                    color: Colors.white.withOpacity(0.7), size: 20),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFEF4444),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHero() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _floatAnimation.value * 0.3),
        child: child,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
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
          border: Border.all(color: Colors.white.withOpacity(0.18), width: 1.2),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 40,
                spreadRadius: -5,
                offset: const Offset(0, 18)),
            BoxShadow(
                color: const Color(0xFF3B6EFF).withOpacity(0.12),
                blurRadius: 50,
                spreadRadius: -10,
                offset: const Offset(0, 10)),
          ],
        ),
        child: Row(
          children: [
            // Avatar with glow ring + online dot
            Stack(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: const Color(0xFF3B6EFF).withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 6)),
                    ],
                  ),
                ),
                Positioned(
                  left: 3,
                  top: 3,
                  child: ClipOval(
                    child: _photoUrl.isNotEmpty
                        ? Image.network(
                      _photoUrl,
                      width: 62,
                      height: 62,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _defaultAvatar(),
                    )
                        : _defaultAvatar(),
                  ),
                ),
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF10B981),
                      border: Border.all(
                          color: const Color(0xFF060D2E), width: 2),
                      boxShadow: [
                        BoxShadow(
                            color: const Color(0xFF10B981).withOpacity(0.6),
                            blurRadius: 6),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back,',
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.45),
                        letterSpacing: 0.5),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _userName,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.1),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (_userEmail.isNotEmpty)
                    Text(
                      _userEmail,
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.35)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(colors: [
                        const Color(0xFF3B6EFF).withOpacity(0.25),
                        const Color(0xFF8B5CF6).withOpacity(0.25),
                      ]),
                      border: Border.all(
                          color: const Color(0xFF3B6EFF).withOpacity(0.4),
                          width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified_rounded,
                            color: Color(0xFF60A5FA), size: 11),
                        const SizedBox(width: 4),
                        Text(
                          'ServiQ Member',
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white.withOpacity(0.75),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3),
                        ),
                      ],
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

  Widget _defaultAvatar() => Container(
    width: 62,
    height: 62,
    color: const Color(0xFF1A3AFF).withOpacity(0.3),
    child: const Icon(Icons.person_rounded, color: Colors.white, size: 30),
  );
}

// ─────────────────────────────────────────────
// ── Action Item Model ──
// ─────────────────────────────────────────────
class _ActionItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _ActionItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });
}

// ─────────────────────────────────────────────
// ── Action Card ──
// ─────────────────────────────────────────────
class _ActionCard extends StatefulWidget {
  final _ActionItem item;
  const _ActionCard({required this.item});

  @override
  State<_ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<_ActionCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.93).animate(
        CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item     = widget.item;
    final isLogout = item.title == 'Logout';

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        item.onTap();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isLogout
                  ? [
                Colors.white.withOpacity(0.07),
                Colors.white.withOpacity(0.03),
              ]
                  : [
                Colors.white.withOpacity(0.13),
                Colors.white.withOpacity(0.05),
              ],
            ),
            border: Border.all(
              color: isLogout
                  ? Colors.white.withOpacity(0.09)
                  : item.gradient.first.withOpacity(0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 18,
                  spreadRadius: -4,
                  offset: const Offset(0, 8)),
              if (!isLogout)
                BoxShadow(
                    color: item.gradient.first.withOpacity(0.12),
                    blurRadius: 20,
                    spreadRadius: -6,
                    offset: const Offset(0, 6)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon box
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: isLogout
                        ? null
                        : LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: item.gradient,
                    ),
                    color: isLogout ? Colors.white.withOpacity(0.07) : null,
                    boxShadow: isLogout
                        ? []
                        : [
                      BoxShadow(
                          color:
                          item.gradient.first.withOpacity(0.45),
                          blurRadius: 14,
                          offset: const Offset(0, 5))
                    ],
                  ),
                  child: Stack(
                    children: [
                      if (!isLogout)
                        Positioned(
                          top: 0, left: 0, right: 0,
                          height: 23,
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
                        child: Icon(
                          item.icon,
                          color: isLogout
                              ? Colors.white.withOpacity(0.35)
                              : Colors.white,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),

                // Text labels
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: isLogout
                              ? Colors.white.withOpacity(0.4)
                              : Colors.white,
                          letterSpacing: 0.1),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: TextStyle(
                          fontSize: 10,
                          color: isLogout
                              ? Colors.white.withOpacity(0.2)
                              : Colors.white.withOpacity(0.4),
                          fontWeight: FontWeight.w500),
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
}

// ─────────────────────────────────────────────
// ── Supporting Widgets ──
// ─────────────────────────────────────────────
class _GlowOrb extends StatelessWidget {
  final double size;
  final Color  color;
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
  List.generate(22, (i) => _Particle(seed: i));

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 8))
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
        size = 1.0 + (seed % 3) * 0.8,
        speed = 0.2 + (seed % 5) * 0.07,
        opacity = 0.10 + (seed % 4) * 0.06;
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double          progress;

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