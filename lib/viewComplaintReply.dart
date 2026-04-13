// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/sendComplaint.dart';
// import 'package:streamlined/userhome.dart';
// import 'package:streamlined/viewServiceStations.dart';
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
//       home: ViewComplaintReply(title: 'View Users'),
//     );
//   }
// }
//
// class ViewComplaintReply extends StatefulWidget {
//   const ViewComplaintReply({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewComplaintReply> createState() => _ViewComplaintReplyState();
// }
//
// class _ViewComplaintReplyState extends State<ViewComplaintReply> {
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
//       String lid = sh.getString('lid').toString();
//       String apiUrl = '$urls/viewComplaintReply/';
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
//             'id': item['id'],
//             'date': item['date'],
//             'status': item['status'],
//             'complaint': item['complaint'],
//             'reply': item['reply'],
//           });
//         }
//         setState(() {
//           users = tempList;
//           filteredUsers = tempList
//               .where((user) =>
//               user['date']
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchValue.toLowerCase()))
//               .toList();
//           nameSuggestions = users.map((e) => e['date'].toString()).toSet().toList();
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
//           appBar: AppBar(
//             backgroundColor: Color.fromARGB(255, 232, 177, 61),
//             title: Text('Search by name'),
//             // suggestions: nameSuggestions,
//             // onSearch: (value) {
//             //   setState(() {
//             //     filteredUsers = users
//             //         .where((user) => user['name']
//             //         .toString()
//             //         .toLowerCase()
//             //         .contains(value.toLowerCase()))
//             //         .toList();
//             //   });
//             // },
//           ),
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
//                   // leading: CircleAvatar(
//                   //   backgroundImage: NetworkImage(user['logo']),
//                   //   radius: 30,
//                   // ),
//                   title: Text(user['date'], style: TextStyle(fontWeight: FontWeight.bold)),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("date: ${user['date']}"),
//                       Text("status: ${user['status']}"),
//                       Text("complaint: ${user['complaint']}"),
//                       Text("reply: ${user['reply']}"),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//           floatingActionButton: FloatingActionButton(onPressed: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>SendComplaint(title: '',)));
//           },
//           child: Icon(Icons.add),
//
//           ),
//         ));
//   }
// }

import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:streamlined/sendComplaint.dart';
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
      home: ViewComplaintReply(title: 'My Complaints'),
    );
  }
}

class ViewComplaintReply extends StatefulWidget {
  const ViewComplaintReply({super.key, required this.title});
  final String title;

  @override
  State<ViewComplaintReply> createState() => _ViewComplaintReplyState();
}

class _ViewComplaintReplyState extends State<ViewComplaintReply>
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

  // ── Fetch (original viewUsers — unchanged) ──
  Future<void> viewUsers(String searchValue) async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid  = sh.getString('lid').toString();
      String apiUrl = '$urls/viewComplaintReply/';

      var response =
      await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id':        item['id'],
            'date':      item['date'],
            'status':    item['status'],
            'complaint': item['complaint'],
            'reply':     item['reply'],
          });
        }
        setState(() {
          users = tempList;
          filteredUsers = tempList
              .where((u) => u['date']
              .toString()
              .toLowerCase()
              .contains(searchValue.toLowerCase()))
              .toList();
          nameSuggestions =
              users.map((e) => e['date'].toString()).toSet().toList();
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Error fetching complaints: $e");
    }
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      filteredUsers = users
          .where((u) => u['date']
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
                      color: const Color(0xFFEF4444),
                      opacity: 0.16),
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
                      color: const Color(0xFF3B6EFF),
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
                                    Color(0xFF8B5CF6),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${filteredUsers.length} Complaint${filteredUsers.length == 1 ? '' : 's'}',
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
                            20, 4, 20, 120),
                        itemCount: filteredUsers.length,
                        itemBuilder: (ctx, i) =>
                            _ComplaintCard(
                              data: filteredUsers[i],
                              index: i,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Bottom Send Complaint Button ──
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF000510).withOpacity(0),
                      const Color(0xFF000510).withOpacity(0.95),
                      const Color(0xFF000510),
                    ],
                  ),
                ),
                child: _SendComplaintButton(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => SendComplaint(title: '')),
                  ),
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
                    text: 'Complaints',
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
          hintText: 'Search by date...',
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
              color: Colors.white.withOpacity(0.07),
              border: Border.all(
                  color: Colors.white.withOpacity(0.12), width: 1),
            ),
            child: Icon(Icons.inbox_rounded,
                color: Colors.white.withOpacity(0.25), size: 32),
          ),
          const SizedBox(height: 16),
          Text('No complaints yet',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 15,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('Tap + to file a new complaint',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.25), fontSize: 12)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Complaint Card ──
// ─────────────────────────────────────────────
class _ComplaintCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final int index;

  const _ComplaintCard({required this.data, required this.index});

  @override
  State<_ComplaintCard> createState() => _ComplaintCardState();
}

class _ComplaintCardState extends State<_ComplaintCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double>   _scale;
  bool _expanded = false;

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

  // Status color + label
  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
      case 'closed':
        return const Color(0xFF10B981);
      case 'pending':
        return const Color(0xFFF59E0B);
      case 'rejected':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF3B6EFF);
    }
  }

  IconData _statusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
      case 'closed':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.hourglass_empty_rounded;
      case 'rejected':
        return Icons.cancel_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final d      = widget.data;
    final status = (d['status'] ?? 'pending').toString();
    final color  = _statusColor(status);
    final hasReply = d['reply'] != null &&
        d['reply'].toString().trim().isNotEmpty &&
        d['reply'].toString().trim() != 'null';

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        setState(() => _expanded = !_expanded);
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.12),
                Colors.white.withOpacity(0.04),
              ],
            ),
            border: Border.all(
                color: Colors.white.withOpacity(0.13), width: 1.1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.28),
                  blurRadius: 22,
                  spreadRadius: -4,
                  offset: const Offset(0, 10)),
              BoxShadow(
                  color: color.withOpacity(0.07),
                  blurRadius: 24,
                  spreadRadius: -6,
                  offset: const Offset(0, 6)),
            ],
          ),
          child: Column(
            children: [
              // ── Header ──
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Status icon badge
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: color.withOpacity(0.15),
                        border: Border.all(
                            color: color.withOpacity(0.35), width: 1),
                      ),
                      child: Icon(_statusIcon(status), color: color, size: 22),
                    ),

                    const SizedBox(width: 14),

                    // Date + status badge
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.calendar_today_rounded,
                                  size: 12,
                                  color: Colors.white.withOpacity(0.4)),
                              const SizedBox(width: 5),
                              Text(
                                d['date'] ?? '—',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          // Status pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: color.withOpacity(0.12),
                              border: Border.all(
                                  color: color.withOpacity(0.4), width: 1),
                            ),
                            child: Text(
                              status.toUpperCase(),
                              style: TextStyle(
                                  fontSize: 10,
                                  color: color,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Reply indicator + chevron
                    Column(
                      children: [
                        if (hasReply)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: const Color(0xFF10B981).withOpacity(0.12),
                              border: Border.all(
                                  color: const Color(0xFF10B981)
                                      .withOpacity(0.4),
                                  width: 1),
                            ),
                            child: const Text('Reply',
                                style: TextStyle(
                                    fontSize: 9,
                                    color: Color(0xFF10B981),
                                    fontWeight: FontWeight.w700)),
                          ),
                        const SizedBox(height: 4),
                        AnimatedRotation(
                          turns: _expanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 220),
                          child: Icon(Icons.keyboard_arrow_down_rounded,
                              color: Colors.white.withOpacity(0.4),
                              size: 22),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Expanded ──
              AnimatedSize(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeInOut,
                child: _expanded
                    ? Column(
                  children: [
                    Divider(
                        color: Colors.white.withOpacity(0.08),
                        height: 0,
                        thickness: 1),
                    Padding(
                      padding:
                      const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Complaint bubble
                          _BubbleBlock(
                            label: 'Your Complaint',
                            text: d['complaint'] ?? '—',
                            icon: Icons.report_problem_rounded,
                            color: const Color(0xFFEF4444),
                            alignRight: false,
                          ),

                          const SizedBox(height: 12),

                          // Reply bubble
                          _BubbleBlock(
                            label: hasReply ? 'Admin Reply' : 'No reply yet',
                            text: hasReply
                                ? d['reply'].toString()
                                : 'Your complaint is being reviewed. We\'ll get back to you soon.',
                            icon: hasReply
                                ? Icons.support_agent_rounded
                                : Icons.hourglass_empty_rounded,
                            color: hasReply
                                ? const Color(0xFF10B981)
                                : Colors.white.withOpacity(0.25),
                            alignRight: true,
                            muted: !hasReply,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Chat-style Bubble Block ──
// ─────────────────────────────────────────────
class _BubbleBlock extends StatelessWidget {
  final String   label;
  final String   text;
  final IconData icon;
  final Color    color;
  final bool     alignRight;
  final bool     muted;

  const _BubbleBlock({
    required this.label,
    required this.text,
    required this.icon,
    required this.color,
    required this.alignRight,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        // Label row
        Row(
          mainAxisAlignment:
          alignRight ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            if (!alignRight) ...[
              Icon(icon, color: color, size: 13),
              const SizedBox(width: 5),
            ],
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    color: muted
                        ? Colors.white.withOpacity(0.3)
                        : color.withOpacity(0.85),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2)),
            if (alignRight) ...[
              const SizedBox(width: 5),
              Icon(icon, color: muted ? Colors.white.withOpacity(0.3) : color,
                  size: 13),
            ],
          ],
        ),
        const SizedBox(height: 6),
        // Bubble
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(14),
              topRight: const Radius.circular(14),
              bottomLeft: alignRight
                  ? const Radius.circular(14)
                  : const Radius.circular(4),
              bottomRight: alignRight
                  ? const Radius.circular(4)
                  : const Radius.circular(14),
            ),
            color: muted
                ? Colors.white.withOpacity(0.05)
                : color.withOpacity(0.1),
            border: Border.all(
                color: muted
                    ? Colors.white.withOpacity(0.08)
                    : color.withOpacity(0.25),
                width: 1),
          ),
          child: Text(
            text,
            style: TextStyle(
                fontSize: 13,
                color: muted
                    ? Colors.white.withOpacity(0.3)
                    : Colors.white.withOpacity(0.82),
                height: 1.5,
                fontStyle: muted ? FontStyle.italic : FontStyle.normal),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// ── Send Complaint Button ──
// ─────────────────────────────────────────────
class _SendComplaintButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SendComplaintButton({required this.onTap});

  @override
  State<_SendComplaintButton> createState() => _SendComplaintButtonState();
}

class _SendComplaintButtonState extends State<_SendComplaintButton>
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
        widget.onTap();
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
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
            ),
            boxShadow: [
              BoxShadow(
                  color: const Color(0xFFEF4444).withOpacity(0.5),
                  blurRadius: 22,
                  spreadRadius: -2,
                  offset: const Offset(0, 8)),
            ],
            border: Border.all(
                color: Colors.white.withOpacity(0.15), width: 1),
          ),
          child: Stack(
            children: [
              // 3D shine
              Positioned(
                top: 0, left: 0, right: 0,
                height: 27,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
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
                    Icon(Icons.report_problem_rounded,
                        color: Colors.white, size: 18),
                    SizedBox(width: 10),
                    Text(
                      'Send a Complaint',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward_rounded,
                        color: Colors.white, size: 16),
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