// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/userhome.dart';
//
// void main() {
//   runApp(const ViewHouseApp());
// }
//
// class ViewHouseApp extends StatelessWidget {
//   const ViewHouseApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: MyBookings(title: 'My Bookings'),
//     );
//   }
// }
//
// class MyBookings extends StatefulWidget {
//   const MyBookings({super.key, required this.title});
//   final String title;
//
//   @override
//   State<MyBookings> createState() => _MyBookingsState();
// }
//
// class _MyBookingsState extends State<MyBookings> {
//   List<Map<String, dynamic>> users = [];
//   List<Map<String, dynamic>> filteredUsers = [];
//   List<String> nameSuggestions = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers("");
//   }
//
//   Future<void> viewUsers(String searchValue) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//       String apiUrl = '$urls/user_viewbookedservice/';
//
//       var response = await http.post(
//         Uri.parse(apiUrl),
//         body: {'lid': lid},
//       );
//
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'date': item['date'].toString(),
//             'token': item['token'].toString(),
//             'Expected_Time': item['Expected_Time'].toString(),
//             'Station_Name': item['Station_Name'].toString(),
//             'from_time': item['from_time'].toString(),
//             'to_time': item['to_time'].toString(),
//             'status': item['status'].toString(),
//           });
//         }
//
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList.where((user) {
//             return user['Station_Name']
//                 .toString()
//                 .toLowerCase()
//                 .contains(searchValue.toLowerCase());
//           }).toList();
//
//           nameSuggestions = users
//               .map((e) => e['Station_Name'].toString())
//               .toSet()
//               .toList();
//         });
//       } else {
//         Fluttertoast.showToast(msg: 'No data found');
//       }
//     } catch (e) {
//       debugPrint("Error fetching users: $e");
//       Fluttertoast.showToast(msg: 'Error fetching bookings');
//     }
//   }
//
//   Future<void> cancelBooking(String bookingId) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url') ?? '';
//
//       final urls = Uri.parse('$url/userCancel_booking/');
//
//       final response = await http.post(
//         urls,
//         body: {
//           'bid': bookingId,
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         String status = data['status'].toString();
//
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Cancel successful');
//           await viewUsers(""); // refresh list
//         } else {
//           Fluttertoast.showToast(msg: 'Cancel failed');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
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
//         ),
//         body: filteredUsers.isEmpty
//             ? const Center(child: Text("No bookings found"))
//             : ListView.builder(
//           shrinkWrap: true,
//           physics: const BouncingScrollPhysics(),
//           itemCount: filteredUsers.length,
//           itemBuilder: (context, index) {
//             final user = filteredUsers[index];
//
//             if (user['status'] == 'Approved' ||
//                 user['status'] == 'pending') {
//               return Card(
//                 margin: const EdgeInsets.all(10),
//                 elevation: 5,
//                 child: ListTile(
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("Date: ${user['date']}"),
//                       Text("Token: ${user['token']}"),
//                       Text("expected_time: ${user['Expected_Time']}"),
//                       Text("Station Name: ${user['Station_Name']}"),
//                       Text("From Time: ${user['from_time']}"),
//                       Text("To Time: ${user['to_time']}"),
//                       Text("Status: ${user['status']}"),
//                       const SizedBox(height: 10),
//                       if (user['status'] == 'Approved') ...[
//                         ElevatedButton(
//                           onPressed: () async {
//                             await cancelBooking(user['id'].toString());
//                           },
//                           child: const Text('Cancel'),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),
//               );
//             }
//
//             return const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/userhome.dart';

void main() {
  runApp(const ViewHouseApp());
}

class ViewHouseApp extends StatelessWidget {
  const ViewHouseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyBookings(title: 'My Bookings'),
    );
  }
}

class MyBookings extends StatefulWidget {
  const MyBookings({super.key, required this.title});
  final String title;

  @override
  State<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends State<MyBookings> with TickerProviderStateMixin {

  // ── Data (original — unchanged) ──
  List<Map<String, dynamic>> users         = [];
  List<Map<String, dynamic>> filteredUsers = [];
  List<String>               nameSuggestions = [];

  bool   _loading = true;
  String _searchQuery = '';

  // ── Animations ──
  late AnimationController _floatController;
  late AnimationController _entryController;
  late Animation<double>   _floatAnimation;
  late Animation<double>   _fadeIn;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    _floatAnimation = Tween<double>(begin: -6, end: 6).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
      ),
    );

    viewUsers("");
  }

  @override
  void dispose() {
    _floatController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  // ── Fetch (original viewUsers — unchanged) ──
  Future<void> viewUsers(String searchValue) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid  = sh.getString('lid') ?? '';
      String apiUrl = '$urls/user_viewbookedservice/';

      var response = await http.post(
        Uri.parse(apiUrl),
        body: {'lid': lid},
      );

      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id':            item['id'].toString(),
            'date':          item['date'].toString(),
            'token':         item['token'].toString(),
            'Expected_Time': item['Expected_Time'].toString(),
            'Station_Name':  item['Station_Name'].toString(),
            'from_time':     item['from_time'].toString(),
            'to_time':       item['to_time'].toString(),
            'status':        item['status'].toString(),
          });
        }
        setState(() {
          users = tempList;
          filteredUsers = tempList.where((u) {
            return u['Station_Name']
                .toString()
                .toLowerCase()
                .contains(searchValue.toLowerCase());
          }).toList();
          nameSuggestions =
              users.map((e) => e['Station_Name'].toString()).toSet().toList();
          _loading = false;
        });
      } else {
        Fluttertoast.showToast(msg: 'No data found');
        setState(() => _loading = false);
      }
    } catch (e) {
      debugPrint("Error fetching users: $e");
      Fluttertoast.showToast(msg: 'Error fetching bookings');
      setState(() => _loading = false);
    }
  }

  // ── Cancel (original cancelBooking — unchanged) ──
  Future<void> cancelBooking(String bookingId) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';
      final uri = Uri.parse('$url/userCancel_booking/');

      final response = await http.post(uri, body: {'bid': bookingId});

      if (response.statusCode == 200) {
        final data   = jsonDecode(response.body);
        String status = data['status'].toString();
        if (status == 'ok') {
          Fluttertoast.showToast(msg: 'Booking cancelled');
          await viewUsers("");
        } else {
          Fluttertoast.showToast(msg: 'Cancel failed');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      filteredUsers = users.where((u) {
        return u['Station_Name']
            .toString()
            .toLowerCase()
            .contains(query.toLowerCase());
      }).toList();
    });
  }

  // Only show Approved / pending (original filter logic — unchanged)
  List<Map<String, dynamic>> get _visibleBookings => filteredUsers
      .where((u) =>
  u['status'] == 'Approved' || u['status'] == 'pending')
      .toList();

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
                  top: 40 + _floatAnimation.value,
                  right: -70,
                  child: _GlowOrb(
                      size: 240,
                      color: const Color(0xFF3B6EFF),
                      opacity: 0.17),
                ),
                Positioned(
                  bottom: 100 - _floatAnimation.value,
                  left: -80,
                  child: _GlowOrb(
                      size: 260,
                      color: const Color(0xFF8B5CF6),
                      opacity: 0.15),
                ),
                Positioned(
                  top: 220 - _floatAnimation.value * 0.4,
                  left: 10,
                  child: _GlowOrb(
                      size: 110,
                      color: const Color(0xFF06B6D4),
                      opacity: 0.12),
                ),
              ]),
            ),

            // ── Particles ──
            const _ParticleField(),

            // ── Content ──
            SafeArea(
              child: FadeTransition(
                opacity: _fadeIn,
                child: Column(
                  children: [
                    // ── Top Bar ──
                    _buildTopBar(context),

                    const SizedBox(height: 14),

                    // ── Search Bar ──
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _buildSearchBar(),
                    ),

                    const SizedBox(height: 14),

                    // ── Results count ──
                    if (!_loading)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: Row(
                          children: [
                            Container(
                              width: 3,
                              height: 14,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0xFF3B6EFF),
                                    Color(0xFF8B5CF6),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${_visibleBookings.length} Active Booking${_visibleBookings.length == 1 ? '' : 's'}',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.45),
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 10),

                    // ── List ──
                    Expanded(
                      child: _loading
                          ? const Center(
                        child: CircularProgressIndicator(
                            color: Color(0xFF3B6EFF),
                            strokeWidth: 2.5),
                      )
                          : _visibleBookings.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                            20, 4, 20, 30),
                        itemCount: _visibleBookings.length,
                        itemBuilder: (ctx, i) => _BookingCard(
                          data: _visibleBookings[i],
                          index: i,
                          onCancel: () async {
                            await cancelBooking(
                                _visibleBookings[i]['id']);
                          },
                        ),
                      ),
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

  // ─────────────────────────────────────
  // TOP BAR
  // ─────────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 10, 22, 0),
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
          Expanded(
            child: RichText(
              text: const TextSpan(children: [
                TextSpan(
                    text: 'My ',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                TextSpan(
                    text: 'Bookings',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF60A5FA))),
              ]),
            ),
          ),
          // Refresh
          GestureDetector(
            onTap: () {
              setState(() => _loading = true);
              viewUsers(_searchQuery);
            },
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white.withOpacity(0.08),
                border: Border.all(
                    color: Colors.white.withOpacity(0.14), width: 1),
              ),
              child: Icon(Icons.refresh_rounded,
                  color: Colors.white.withOpacity(0.7), size: 18),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────
  // SEARCH BAR
  // ─────────────────────────────────────
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.88),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 14,
              offset: const Offset(0, 5)),
        ],
      ),
      child: TextField(
        onChanged: _onSearch,
        style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 14,
            fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: 'Search by station name...',
          hintStyle: TextStyle(
              color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded,
              color: const Color(0xFF3B6EFF).withOpacity(0.7), size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
            icon: Icon(Icons.close_rounded,
                color: const Color(0xFF1E293B).withOpacity(0.5),
                size: 18),
            onPressed: () => _onSearch(''),
          )
              : null,
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // EMPTY STATE
  // ─────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withOpacity(0.07),
              border: Border.all(
                  color: Colors.white.withOpacity(0.12), width: 1),
            ),
            child: Icon(Icons.bookmark_border_rounded,
                color: Colors.white.withOpacity(0.25), size: 32),
          ),
          const SizedBox(height: 16),
          Text('No active bookings',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 15,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('Your upcoming bookings will appear here',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.25), fontSize: 12)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Booking Card ──
// ─────────────────────────────────────────────
class _BookingCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final int                  index;
  final Future<void> Function() onCancel;

  const _BookingCard({
    required this.data,
    required this.index,
    required this.onCancel,
  });

  @override
  State<_BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends State<_BookingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double>   _scale;
  bool _cancelling = false;

  // Status helpers
  Color _statusColor(String s) {
    switch (s.toLowerCase()) {
      case 'approved':
        return const Color(0xFF10B981);
      case 'pending':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF3B6EFF);
    }
  }

  IconData _statusIcon(String s) {
    switch (s.toLowerCase()) {
      case 'approved':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.hourglass_empty_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  void _confirmCancel(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0D1B5E),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Cancel Booking',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Are you sure you want to cancel your booking at:',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.6), fontSize: 13),
            ),
            const SizedBox(height: 12),
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFEF4444).withOpacity(0.1),
                border: Border.all(
                    color: const Color(0xFFEF4444).withOpacity(0.3),
                    width: 1),
              ),
              child: Row(
                children: [
                  const Icon(Icons.build_circle_rounded,
                      color: Color(0xFFEF4444), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.data['Station_Name'] ?? '',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Keep it',
                style:
                TextStyle(color: Colors.white.withOpacity(0.45))),
          ),
          GestureDetector(
            onTap: () async {
              Navigator.pop(ctx);
              setState(() => _cancelling = true);
              await widget.onCancel();
              if (mounted) setState(() => _cancelling = false);
            },
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                    colors: [Color(0xFFEF4444), Color(0xFFDC2626)]),
                boxShadow: [
                  BoxShadow(
                      color: const Color(0xFFEF4444).withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4))
                ],
              ),
              child: const Text('Cancel Booking',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d      = widget.data;
    final status = d['status'] ?? 'pending';
    final sColor = _statusColor(status);
    final isApproved = status == 'Approved';

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp:   (_) => _pressCtrl.reverse(),
      onTapCancel: () => _pressCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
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
                color: Colors.white.withOpacity(0.14), width: 1.1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.28),
                  blurRadius: 22,
                  spreadRadius: -4,
                  offset: const Offset(0, 10)),
              BoxShadow(
                  color: sColor.withOpacity(0.08),
                  blurRadius: 24,
                  spreadRadius: -6,
                  offset: const Offset(0, 6)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Row 1: Station + Status ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Station icon box
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            sColor.withOpacity(0.25),
                            sColor.withOpacity(0.08),
                          ],
                        ),
                        border: Border.all(
                            color: sColor.withOpacity(0.4), width: 1),
                      ),
                      child: Icon(_statusIcon(status),
                          color: sColor, size: 24),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d['Station_Name'] ?? '—',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.1),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 5),
                          // Status pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: sColor.withOpacity(0.12),
                              border: Border.all(
                                  color: sColor.withOpacity(0.4),
                                  width: 1),
                            ),
                            child: Text(
                              status.toUpperCase(),
                              style: TextStyle(
                                  fontSize: 10,
                                  color: sColor,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Token badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3B6EFF), Color(0xFF8B5CF6)],
                        ),
                        boxShadow: [
                          BoxShadow(
                              color:
                              const Color(0xFF3B6EFF).withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text('TOKEN',
                              style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.white.withOpacity(0.7),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0)),
                          Text(
                            d['token'] ?? '—',
                            style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ── Divider ──
                Divider(
                    color: Colors.white.withOpacity(0.08),
                    thickness: 1,
                    height: 0),

                const SizedBox(height: 14),

                // ── Details grid ──
                Row(
                  children: [
                    Expanded(
                      child: _InfoTile(
                        icon: Icons.calendar_today_rounded,
                        label: 'Date',
                        value: d['date'] ?? '—',
                        color: const Color(0xFF60A5FA),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _InfoTile(
                        icon: Icons.timer_outlined,
                        label: 'Can Visit From',
                        value: d['Expected_Time'] ?? '—',
                        color: const Color(0xFF8B5CF6),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ── Time row ──
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white.withOpacity(0.05),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.08), width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _TimeTag(
                        icon: Icons.play_arrow_rounded,
                        label: 'FROM',
                        time: d['from_time'] ?? '—',
                        color: const Color(0xFF10B981),
                      ),
                      Icon(Icons.arrow_forward_rounded,
                          color: Colors.white.withOpacity(0.2), size: 18),
                      _TimeTag(
                        icon: Icons.stop_rounded,
                        label: 'TO',
                        time: d['to_time'] ?? '—',
                        color: const Color(0xFFEC4899),
                        alignEnd: true,
                      ),
                    ],
                  ),
                ),

                // ── Cancel button (Approved only) ──
                if (isApproved) ...[
                  const SizedBox(height: 14),
                  _CancelButton(
                    isCancelling: _cancelling,
                    onTap: () => _confirmCancel(context),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Info Tile ──
// ─────────────────────────────────────────────
class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String   label;
  final String   value;
  final Color    color;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 9,
                        color: Colors.white.withOpacity(0.35),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3)),
                const SizedBox(height: 1),
                Text(value,
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.85),
                        fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Time Tag ──
// ─────────────────────────────────────────────
class _TimeTag extends StatelessWidget {
  final IconData icon;
  final String   label;
  final String   time;
  final Color    color;
  final bool     alignEnd;

  const _TimeTag({
    required this.icon,
    required this.label,
    required this.time,
    required this.color,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!alignEnd) ...[
              Icon(icon, color: color, size: 12),
              const SizedBox(width: 4),
            ],
            Text(label,
                style: TextStyle(
                    fontSize: 9,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8)),
            if (alignEnd) ...[
              const SizedBox(width: 4),
              Icon(icon, color: color, size: 12),
            ],
          ],
        ),
        const SizedBox(height: 2),
        Text(time,
            style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.88),
                fontWeight: FontWeight.w800)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// ── Cancel Button ──
// ─────────────────────────────────────────────
class _CancelButton extends StatefulWidget {
  final bool         isCancelling;
  final VoidCallback onTap;

  const _CancelButton(
      {required this.isCancelling, required this.onTap});

  @override
  State<_CancelButton> createState() => _CancelButtonState();
}

class _CancelButtonState extends State<_CancelButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.isCancelling ? null : (_) => _ctrl.forward(),
      onTapUp: widget.isCancelling
          ? null
          : (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: widget.isCancelling ? 0.6 : 1.0,
          child: Container(
            width: double.infinity,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
              ),
              boxShadow: [
                BoxShadow(
                    color: const Color(0xFFEF4444).withOpacity(0.4),
                    blurRadius: 14,
                    spreadRadius: -2,
                    offset: const Offset(0, 6)),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 0, left: 0, right: 0,
                  height: 23,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(13),
                        topRight: Radius.circular(13),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.18),
                          Colors.white.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: widget.isCancelling
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2),
                  )
                      : const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.cancel_rounded,
                          color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Cancel Booking',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4),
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