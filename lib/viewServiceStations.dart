// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:streamlined/userhome.dart';
// import 'package:streamlined/viewBusiness.dart';
// import 'package:streamlined/viewFreeSlots.dart';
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
//       home: ViewServiceStation(title: 'View Users'),
//     );
//   }
// }
//
// class ViewServiceStation extends StatefulWidget {
//   const ViewServiceStation({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewServiceStation> createState() => _ViewServiceStationState();
// }
//
// class _ViewServiceStationState extends State<ViewServiceStation> {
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
//       String bid = sh.getString('bid').toString();
//       String img = sh.getString('img_url') ?? '';
//       String apiUrl = '$urls/user_viewservicestation/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'bid':bid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'id': item['id'],
//             'name': item['name'],
//             'email': item['email'],
//             'phoneno': item['phoneno'],
//             'city': item['city'],
//             'state': item['state'],
//             'latitude': item['latitude'],
//             'longitude': item['longitude'],
//             'photo': img + item['photo'],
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
//             MaterialPageRoute(builder: (context) => const ViewBusiness(title: '',)),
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
//                   leading: CircleAvatar(
//                     backgroundImage: NetworkImage(user['photo']),
//                     radius: 30,
//                   ),
//                   title: Text(user['name'], style: TextStyle(fontWeight: FontWeight.bold)),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("Name: ${user['name']}"),
//                       Text("Email: ${user['email']}"),
//                       Text("Phone number: ${user['phoneno']}"),
//                       Text("City: ${user['city']}"),
//                       Text("State: ${user['state']}"),
//                       Text("Latitude: ${user['latitude']}"),
//                       Text("Longitude: ${user['longitude']}"),
//
//                       ElevatedButton(onPressed: ()async{
//                         SharedPreferences sh= await SharedPreferences.getInstance();
//                         sh.setString('sid', user['id'].toString());
//                         Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewSlot(title: '',)));
//                       }, child: Text('Available Slots')),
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
import 'package:streamlined/viewBusiness.dart';
import 'package:streamlined/viewFreeSlots.dart';

void main() {
  runApp(const ViewHouseApp());
}

class ViewHouseApp extends StatelessWidget {
  const ViewHouseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ViewServiceStation(title: 'Service Stations'),
    );
  }
}

class ViewServiceStation extends StatefulWidget {
  const ViewServiceStation({super.key, required this.title});
  final String title;

  @override
  State<ViewServiceStation> createState() => _ViewServiceStationState();
}

class _ViewServiceStationState extends State<ViewServiceStation>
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
      String bid  = sh.getString('bid').toString();
      String img  = sh.getString('img_url') ?? '';
      String apiUrl = '$urls/user_viewservicestation/';

      var response = await http.post(Uri.parse(apiUrl), body: {'bid': bid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id':        item['id'],
            'name':      item['name'],
            'email':     item['email'],
            'phoneno':   item['phoneno'],
            'city':      item['city'],
            'state':     item['state'],
            'latitude':  item['latitude'],
            'longitude': item['longitude'],
            'photo':     img + item['photo'],
          });
        }
        setState(() {
          users = tempList;
          filteredUsers = tempList
              .where((u) => u['name']
              .toString()
              .toLowerCase()
              .contains(searchValue.toLowerCase()))
              .toList();
          nameSuggestions =
              users.map((e) => e['name'].toString()).toSet().toList();
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Error fetching stations: $e");
    }
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      filteredUsers = users
          .where((u) =>
          u['name'].toString().toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ViewBusiness(title: '')),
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
                      color: const Color(0xFF06B6D4),
                      opacity: 0.18),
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
                      color: const Color(0xFF10B981),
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
                                    Color(0xFF06B6D4),
                                    Color(0xFF8B5CF6),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${filteredUsers.length} Station${filteredUsers.length == 1 ? '' : 's'} Found',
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
                            color: Color(0xFF06B6D4), strokeWidth: 2.5),
                      )
                          : filteredUsers.isEmpty
                          ? _buildEmptyState()
                          : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                            20, 4, 20, 30),
                        itemCount: filteredUsers.length,
                        itemBuilder: (ctx, i) => _StationCard(
                          data: filteredUsers[i],
                          index: i,
                          onSlotsTap: () async {
                            SharedPreferences sh =
                            await SharedPreferences.getInstance();
                            sh.setString(
                                'sid',
                                filteredUsers[i]['id'].toString());
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ViewSlot(title: '')),
                            );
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
              MaterialPageRoute(builder: (_) => const ViewBusiness(title: '')),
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
                    text: 'Service ',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                TextSpan(
                    text: 'Stations',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF06B6D4))),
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
          hintText: 'Search service stations...',
          hintStyle: TextStyle(
              color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded,
              color: const Color(0xFF06B6D4).withOpacity(0.7), size: 20),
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
            child: Icon(Icons.build_circle_rounded,
                color: Colors.white.withOpacity(0.25), size: 32),
          ),
          const SizedBox(height: 16),
          Text('No stations found',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 15,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('Try a different search term',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.25), fontSize: 12)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ── Station Card ──
// ─────────────────────────────────────────────
class _StationCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final int index;
  final VoidCallback onSlotsTap;

  const _StationCard({
    required this.data,
    required this.index,
    required this.onSlotsTap,
  });

  @override
  State<_StationCard> createState() => _StationCardState();
}

class _StationCardState extends State<_StationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double>   _scale;
  bool _expanded = false;

  static const List<List<Color>> _gradients = [
    [Color(0xFF06B6D4), Color(0xFF0284C7)],
    [Color(0xFF10B981), Color(0xFF047857)],
    [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
    [Color(0xFF3B6EFF), Color(0xFF1E40AF)],
    [Color(0xFFF59E0B), Color(0xFFB45309)],
    [Color(0xFFEC4899), Color(0xFFBE185D)],
  ];

  List<Color> get _gradient =>
      _gradients[widget.index % _gradients.length];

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

  @override
  Widget build(BuildContext context) {
    final d = widget.data;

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
                color: Colors.white.withOpacity(0.14), width: 1.1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.28),
                  blurRadius: 22,
                  spreadRadius: -4,
                  offset: const Offset(0, 10)),
              BoxShadow(
                  color: _gradient.first.withOpacity(0.08),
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
                    // Photo
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: _gradient),
                        boxShadow: [
                          BoxShadow(
                              color: _gradient.first.withOpacity(0.45),
                              blurRadius: 14,
                              offset: const Offset(0, 5))
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: d['photo'] != null && d['photo'].isNotEmpty
                            ? Image.network(
                          d['photo'],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.build_circle_rounded,
                              color: Colors.white,
                              size: 26),
                        )
                            : const Icon(Icons.build_circle_rounded,
                            color: Colors.white, size: 26),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Name + location
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d['name'] ?? '',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.1),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.location_on_rounded,
                                  size: 12,
                                  color: _gradient.first.withOpacity(0.8)),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(
                                  '${d['city'] ?? ''}${d['city'] != null && d['state'] != null ? ', ' : ''}${d['state'] ?? ''}',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: _gradient.first.withOpacity(0.85),
                                      fontWeight: FontWeight.w600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.alternate_email_rounded,
                                  size: 11,
                                  color: Colors.white.withOpacity(0.35)),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(
                                  d['email'] ?? '',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.white.withOpacity(0.4)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Chevron
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(Icons.keyboard_arrow_down_rounded,
                          color: Colors.white.withOpacity(0.4), size: 22),
                    ),
                  ],
                ),
              ),

              // ── Expanded details ──
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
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
                      const EdgeInsets.fromLTRB(16, 14, 16, 6),
                      child: Column(
                        children: [
                          // Details grid 2x2
                          Row(
                            children: [
                              Expanded(
                                child: _DetailTile(
                                  icon: Icons.phone_outlined,
                                  label: 'Phone',
                                  value: d['phoneno'] ?? '—',
                                  color: const Color(0xFF10B981),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _DetailTile(
                                  icon: Icons.location_city_outlined,
                                  label: 'City',
                                  value: d['city'] ?? '—',
                                  color: const Color(0xFFF59E0B),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: _DetailTile(
                                  icon: Icons.my_location_rounded,
                                  label: 'Latitude',
                                  value: d['latitude']?.toString() ?? '—',
                                  color: const Color(0xFF3B6EFF),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _DetailTile(
                                  icon: Icons.explore_rounded,
                                  label: 'Longitude',
                                  value: d['longitude']?.toString() ?? '—',
                                  color: const Color(0xFF8B5CF6),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // Available Slots button
                          GestureDetector(
                            onTap: widget.onSlotsTap,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 13),
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(14),
                                gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: _gradient),
                                boxShadow: [
                                  BoxShadow(
                                      color: _gradient.first
                                          .withOpacity(0.45),
                                      blurRadius: 14,
                                      offset: const Offset(0, 5))
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // 3D shine
                                  Positioned(
                                    top: 0, left: 0, right: 0,
                                    height: 22,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        const BorderRadius.only(
                                          topLeft:
                                          Radius.circular(14),
                                          topRight:
                                          Radius.circular(14),
                                        ),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.white
                                                .withOpacity(0.2),
                                            Colors.white
                                                .withOpacity(0),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                          Icons.calendar_today_rounded,
                                          color: Colors.white,
                                          size: 16),
                                      SizedBox(width: 8),
                                      Text(
                                        'View Available Slots',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight:
                                            FontWeight.w700,
                                            letterSpacing: 0.3),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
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
// ── Detail Tile (2-column grid inside card) ──
// ─────────────────────────────────────────────
class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _DetailTile({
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
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 10,
                        color: Colors.white.withOpacity(0.35),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.2)),
                const SizedBox(height: 1),
                Text(
                  value,
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.85),
                      fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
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