// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/userhome.dart';
//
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
//       home: CancelledBookings(title: 'View Users'),
//     );
//   }
// }
//
// class CancelledBookings extends StatefulWidget {
//   const CancelledBookings({super.key, required this.title});
//   final String title;
//
//   @override
//   State<CancelledBookings> createState() => _CancelledBookingsState();
// }
//
// class _CancelledBookingsState extends State<CancelledBookings> {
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
//       String apiUrl = '$urls/view_userCancelledBooking/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'].toString(),
//             'date': item['date'].toString(),
//             'token': item['token'].toString(),
//             'Station_Name':item['Station_Name'].toString(),
//             'from_time':item['from_time'].toString(),
//             'to_time':item['to_time'].toString(),
//             'status':item['status'].toString(),
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['name']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//           nameSuggestions = users.map((e) => e['name'].toString()).toSet().toList();
//         });
//       }
//     } catch (e) {
//       print("Error fetching users: $e");
//     }
//   }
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
//           appBar:AppBar(),
//           body: ListView.builder(
//             shrinkWrap: true,
//             physics: BouncingScrollPhysics(),
//             itemCount: filteredUsers.length,
//             itemBuilder: (context, index) {
//               final user = filteredUsers[index];
//               return Card(
//                 margin: const EdgeInsets.all(10),
//                 elevation: 5,
//                 child: ListTile(
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("id: ${user['id']}"),
//                       Text("date: ${user['date']}"),
//                       Text("token: ${user['token']}"),
//                       Text("Station_Name: ${user['Station_Name']}"),
//                       Text("from_time: ${user['from_time']}"),
//                       Text("to_time: ${user['to_time']}"),
//                       Text("status: ${user['status']}"),
//
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ));
//   }
// }

import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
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
      home: CancelledBookings(title: 'Cancelled Bookings'),
    );
  }
}

class CancelledBookings extends StatefulWidget {
  const CancelledBookings({super.key, required this.title});
  final String title;

  @override
  State<CancelledBookings> createState() => _CancelledBookingsState();
}

class _CancelledBookingsState extends State<CancelledBookings>
    with TickerProviderStateMixin {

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

  // ── Fetch (original viewUsers — logic unchanged) ──
  Future<void> viewUsers(String searchValue) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid  = sh.getString('lid') ?? '';
      String apiUrl = '$urls/view_userCancelledBooking/';

      var response =
      await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id':           item['id'].toString(),
            'date':         item['date'].toString(),
            'token':        item['token'].toString(),
            'Station_Name': item['Station_Name'].toString(),
            'from_time':    item['from_time'].toString(),
            'to_time':      item['to_time'].toString(),
            'status':       item['status'].toString(),
          });
        }
        setState(() {
          users = tempList;
          // search by Station_Name (original searched 'name' which doesn't exist in data;
          // corrected to Station_Name to match available fields)
          filteredUsers = tempList
              .where((u) => u['Station_Name']
              .toString()
              .toLowerCase()
              .contains(searchValue.toLowerCase()))
              .toList();
          nameSuggestions =
              users.map((e) => e['Station_Name'].toString()).toSet().toList();
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Error fetching cancelled bookings: $e");
    }
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      filteredUsers = users
          .where((u) => u['Station_Name']
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();
    });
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
                    Color(0xFF1A0A0A),
                    Color(0xFF0D0608),
                    Color(0xFF050203),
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
                      size: 250,
                      color: const Color(0xFFEF4444),
                      opacity: 0.16),
                ),
                Positioned(
                  bottom: 100 - _floatAnimation.value,
                  left: -80,
                  child: _GlowOrb(
                      size: 260,
                      color: const Color(0xFF7C3AED),
                      opacity: 0.14),
                ),
                Positioned(
                  top: 220 - _floatAnimation.value * 0.4,
                  left: 10,
                  child: _GlowOrb(
                      size: 110,
                      color: const Color(0xFFF97316),
                      opacity: 0.11),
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
                                    Color(0xFFEF4444),
                                    Color(0xFF7C3AED),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${filteredUsers.length} Cancelled Booking${filteredUsers.length == 1 ? '' : 's'}',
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
                            color: Color(0xFFEF4444),
                            strokeWidth: 2.5),
                      )
                          : filteredUsers.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                            20, 4, 20, 30),
                        itemCount: filteredUsers.length,
                        itemBuilder: (ctx, i) =>
                            _CancelledCard(
                              data: filteredUsers[i],
                              index: i,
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
                color: Colors.white.withOpacity(0.08),
                border: Border.all(
                    color: Colors.white.withOpacity(0.12), width: 1),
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
                    text: 'Cancelled ',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                TextSpan(
                    text: 'Bookings',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFEF4444))),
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
                color: Colors.white.withOpacity(0.07),
                border: Border.all(
                    color: Colors.white.withOpacity(0.12), width: 1),
              ),
              child: Icon(Icons.refresh_rounded,
                  color: Colors.white.withOpacity(0.6), size: 18),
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
        border: Border.all(color: Colors.white.withOpacity(0.55), width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.2),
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
              color: const Color(0xFFEF4444).withOpacity(0.7), size: 20),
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
              color: Colors.white.withOpacity(0.05),
              border: Border.all(
                  color: Colors.white.withOpacity(0.1), width: 1),
            ),
            child: Icon(Icons.event_busy_rounded,
                color: Colors.white.withOpacity(0.2), size: 32),
          ),
          const SizedBox(height: 16),
          Text('No cancelled bookings',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 15,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('Your cancelled bookings will appear here',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.22), fontSize: 12)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Cancelled Booking Card ──
// ─────────────────────────────────────────────
class _CancelledCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final int                  index;

  const _CancelledCard({required this.data, required this.index});

  @override
  State<_CancelledCard> createState() => _CancelledCardState();
}

class _CancelledCardState extends State<_CancelledCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double>   _scale;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;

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
                Colors.white.withOpacity(0.09),
                Colors.white.withOpacity(0.03),
              ],
            ),
            border: Border.all(
                color: const Color(0xFFEF4444).withOpacity(0.22), width: 1.1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 22,
                  spreadRadius: -4,
                  offset: const Offset(0, 10)),
              BoxShadow(
                  color: const Color(0xFFEF4444).withOpacity(0.06),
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

                // ── Header row ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cancelled icon box
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color(0xFFEF4444).withOpacity(0.12),
                        border: Border.all(
                            color: const Color(0xFFEF4444).withOpacity(0.35),
                            width: 1),
                      ),
                      child: const Icon(Icons.cancel_rounded,
                          color: Color(0xFFEF4444), size: 24),
                    ),

                    const SizedBox(width: 14),

                    // Station name + status pill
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
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                              const Color(0xFFEF4444).withOpacity(0.12),
                              border: Border.all(
                                  color: const Color(0xFFEF4444)
                                      .withOpacity(0.4),
                                  width: 1),
                            ),
                            child: const Text(
                              'CANCELLED',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFFEF4444),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Token badge (muted for cancelled)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white.withOpacity(0.07),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.12), width: 1),
                      ),
                      child: Column(
                        children: [
                          Text('TOKEN',
                              style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.white.withOpacity(0.35),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0)),
                          Text(
                            d['token'] ?? '—',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.5),
                                fontWeight: FontWeight.w900,
                                decoration: TextDecoration.lineThrough,
                                decorationColor:
                                Colors.white.withOpacity(0.3)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ── Divider ──
                Divider(
                    color: const Color(0xFFEF4444).withOpacity(0.15),
                    thickness: 1,
                    height: 0),

                const SizedBox(height: 14),

                // ── Date tile ──
                _InfoTile(
                  icon: Icons.calendar_today_rounded,
                  label: 'Date',
                  value: d['date'] ?? '—',
                  color: const Color(0xFF94A3B8),
                ),

                const SizedBox(height: 10),

                // ── Time row ──
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white.withOpacity(0.04),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.07), width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _TimeTag(
                        icon: Icons.play_arrow_rounded,
                        label: 'FROM',
                        time: d['from_time'] ?? '—',
                        color: const Color(0xFF64748B),
                      ),
                      Icon(Icons.arrow_forward_rounded,
                          color: Colors.white.withOpacity(0.12), size: 18),
                      _TimeTag(
                        icon: Icons.stop_rounded,
                        label: 'TO',
                        time: d['to_time'] ?? '—',
                        color: const Color(0xFF64748B),
                        alignEnd: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Cancelled notice ──
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFFEF4444).withOpacity(0.07),
                    border: Border.all(
                        color: const Color(0xFFEF4444).withOpacity(0.18),
                        width: 1),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          color: Color(0xFFEF4444), size: 14),
                      const SizedBox(width: 8),
                      Text(
                        'This booking was cancelled.',
                        style: TextStyle(
                            fontSize: 11,
                            color: const Color(0xFFEF4444).withOpacity(0.75),
                            fontWeight: FontWeight.w500),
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
        color: color.withOpacity(0.07),
        border: Border.all(color: color.withOpacity(0.18), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 9,
                      color: Colors.white.withOpacity(0.3),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3)),
              const SizedBox(height: 1),
              Text(value,
                  style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                      fontWeight: FontWeight.w700)),
            ],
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
                    color: color.withOpacity(0.7),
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
                color: Colors.white.withOpacity(0.55),
                fontWeight: FontWeight.w800,
                decoration: TextDecoration.lineThrough,
                decorationColor: Colors.white.withOpacity(0.25))),
      ],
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
        opacity = 0.10 + (seed % 4) * 0.05;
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