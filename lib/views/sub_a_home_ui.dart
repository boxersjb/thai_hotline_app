import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thai_hotline_app/views/about_ui.dart';
import 'package:thai_hotline_app/views/sub_b_home_ui.dart';
import 'package:thai_hotline_app/views/sub_c_home_ui.dart';
import 'package:thai_hotline_app/views/sub_d_home_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUi extends StatefulWidget {
  const SubAHomeUi({super.key});

  @override
  State<SubAHomeUi> createState() => _SubAHomeUiState();
}

class _SubAHomeUiState extends State<SubAHomeUi> {
  final List<Map<String, String>> _items = [
    {
      'title': 'กรมทางหลวงชนบท',
      'phone': '1146',
      'image': 'assets/images/1.png',
    },
    {
      'title': 'ตำรวจท่องเที่ยว',
      'phone': '1155',
      'image': 'assets/images/2.png',
    },
    {'title': 'ตำรวจทางหลวง', 'phone': '1193', 'image': 'assets/images/3.png'},
    {'title': 'ข้อมูลจราจร', 'phone': '1197', 'image': 'assets/images/4.jpg'},
    {'title': 'ขสมก.', 'phone': '1348', 'image': 'assets/images/5.png'},
    {'title': 'บขส.', 'phone': '1490', 'image': 'assets/images/6.png'},
    {
      'title': 'เส้นทางบนทางด่วน',
      'phone': '1543',
      'image': 'assets/images/7.png',
    },
    {'title': 'กรมทางหลวง', 'phone': '1586', 'image': 'assets/images/8.jpg'},
    {
      'title': 'การรถไฟแห่งประเทศไทย',
      'phone': '1690',
      'image': 'assets/images/9.png',
    },
  ];

  Future<void> _callPhone(String number) async {
    final String dial = number.replaceAll(RegExp(r'[^0-9]'), '');
    final Uri uri = Uri(scheme: 'tel', path: dial);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _onTabTap(int index) {
    if (index == 0) return;
    final Widget page = index == 1
        ? SubBHomeUi()
        : index == 2
        ? SubCHomeUi()
        : SubDHomeUi();
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    double scale = (MediaQuery.of(context).size.width / 360).clamp(0.85, 1.15);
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
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 12),
            Text(
              'สายด่วน\nการเดินทาง',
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
                  child: Image.asset('assets/images/subA_pic.png', fit: BoxFit.contain),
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
                                    color: Color.fromARGB(221, 70, 70, 70),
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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
      ),
    );
  }
}
