import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:thai_hotline_app/views/about_ui.dart';
import 'package:thai_hotline_app/views/sub_a_home_ui.dart';
import 'package:thai_hotline_app/views/sub_c_home_ui.dart';
import 'package:thai_hotline_app/views/sub_d_home_ui.dart';

class SubBHomeUi extends StatefulWidget {
  const SubBHomeUi({super.key});

  @override
  State<SubBHomeUi> createState() => _SubBHomeUiState();
}

class _SubBHomeUiState extends State<SubBHomeUi> {
  final List<Map<String, String>> _items = const [
    {'title': 'เหตุฉุกเฉิน', 'phone': '191', 'image': 'assets/images/10.jpg'},
    {
      'title': 'ไฟไหม้ สัตว์ทำร้าย',
      'phone': '199',
      'image': 'assets/images/11.png',
    },
    {'title': 'สายด่วนคนหาย', 'phone': '1192', 'image': 'assets/images/12.jpg'},
    {
      'title': 'อุบัติเหตุดำน้ำ',
      'phone': '1196',
      'image': 'assets/images/13.png',
    },
    {'title': 'แจ้งคนหาย', 'phone': '1300', 'image': 'assets/images/14.png'},
    {
      'title': 'ศูนย์ปลอดภัยคมนาคม',
      'phone': '1356',
      'image': 'assets/images/15.png',
    },
    {
      'title': 'หน่วยแพทย์กู้ชีพ',
      'phone': '1554',
      'image': 'assets/images/16.jpg',
    },
    {'title': 'ศูนย์เอราวัณ', 'phone': '1646', 'image': 'assets/images/17.png'},
    {
      'title': 'เจ็บป่วยฉุกเฉิน',
      'phone': '1669',
      'image': 'assets/images/18.jpg',
    },
  ];

  Future<void> _callPhone(String number) async {
    String dial = number.replaceAll(RegExp(r'[^0-9]'), '');
    Uri uri = Uri(scheme: 'tel', path: dial);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _onTabTap(int index) {
    if (index == 1) return;
    Widget page = index == 0
        ? SubAHomeUi()
        : index == 2
        ? SubCHomeUi()
        : SubDHomeUi();
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => page));
  }

  Widget _buildBottomBar() {
    return BottomNavigationBar(
      currentIndex: 1,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
      selectedIconTheme: IconThemeData(size: 30),
      unselectedIconTheme: IconThemeData(size: 20),
      selectedFontSize: 10,
      unselectedFontSize: 10,
      selectedLabelStyle: TextStyle(height: 1.1),
      unselectedLabelStyle: TextStyle(height: 1.1),
      onTap: _onTabTap,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.directions_car),
          label: 'การเดินทาง',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.warning_amber),
          label: 'อุบัติเหตุ-เหตุฉุกเฉิน',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance),
          label: 'ธนาคาร',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.lightbulb_outline),
          label: 'สาธารณูปโภค',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    double scale = (MediaQuery.of(context).size.width / 360).clamp(
      0.85,
      1.15,
    );
    double heroSize = 140 * scale;
    double iconBox = 44 * scale;
    return Scaffold(
      // AppBar with title
      appBar: AppBar(
        backgroundColor: Colors.orange[200],
        title: Text(
          'สายด่วน Thailand',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutUi()),
              );
            },
          ),
        ],
      ),

      backgroundColor: Colors.orange[50],
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12),
            Text(
              'สายด่วน\nอุบัติเหตุ-เหตุฉุกเฉิน',
              textAlign: TextAlign.center,
              style: GoogleFonts.prompt(
                fontSize: 20 * scale,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20 * scale),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset('assets/images/subB_pic.png', fit: BoxFit.contain),
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: _items.length,
                separatorBuilder: (_, __) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _callPhone(item['phone']!),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: iconBox,
                            height: iconBox,
                            padding: EdgeInsets.all(6 * scale),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Image.asset(
                              item['image']!,
                              fit: BoxFit.contain,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title']!,
                                  style: GoogleFonts.prompt(
                                    fontSize: 15 * scale,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  item['phone']!,
                                  style: GoogleFonts.prompt(
                                    fontSize: 12 * scale,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromARGB(
                                      221,
                                      70,
                                      70,
                                      70,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.call, size: 20),
                            onPressed: () => _callPhone(item['phone']!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }
}
