import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_ui.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_d_home_ui.dart';

class SubCHomeUi extends StatefulWidget {
  const SubCHomeUi({super.key});

  @override
  State<SubCHomeUi> createState() => _SubCHomeUiState();
}

class _SubCHomeUiState extends State<SubCHomeUi> {
  final List<Map<String, String>> _items = const [
    {'title': 'ธนาคารกรุงเทพ', 'phone': '1333', 'image': 'assets/images/19.jpg'},
    {'title': 'ธนาคารออมสิน', 'phone': '1115', 'image': 'assets/images/20.jpg'},
    {'title': 'ธนาคารกสิกรไทย', 'phone': '02-888-8888', 'image': 'assets/images/21.png'},
    {'title': 'ธนาคารกรุงไทย', 'phone': '02-111-1111', 'image': 'assets/images/22.png'},
    {'title': 'ธนาคารกรุงศรีอยุธยา', 'phone': '1572', 'image': 'assets/images/23.png'},
    {'title': 'ทีเอ็มบีธนชาต', 'phone': '1428', 'image': 'assets/images/24.jpg'},
    {'title': 'ซิตี้แบงก์', 'phone': '1588', 'image': 'assets/images/25.png'},
    {'title': 'LH Bank', 'phone': '1327', 'image': 'assets/images/26.png'},
    {'title': 'ธนาคารอาคารสงเคราะห์', 'phone': '02-645-9000', 'image': 'assets/images/27.png'},
    {'title': 'ธนาคารไทยพาณิชย์', 'phone': '02-777-7777', 'image': 'assets/images/28.jpg'},
    {'title': 'ธนาคารเกียรตินาคินภัทร', 'phone': '02-165-5555', 'image': 'assets/images/29.png'},
    {'title': 'ธนาคารไทยเครดิต', 'phone': '02-697-5454', 'image': 'assets/images/30.png'},
    {'title': 'ธนาคารยูโอบี', 'phone': '02-285-1555', 'image': 'assets/images/31.png'},
    {'title': 'ทิสโก้', 'phone': '02-633-6000', 'image': 'assets/images/32.png'},
    {'title': 'ธนาคารอิสลามแห่งประเทศไทย', 'phone': '02-204-2766', 'image': 'assets/images/33.png'},
    {'title': 'ธนาคารซีไอเอ็มบี ไทย', 'phone': '02-626-7777', 'image': 'assets/images/34.png'},
  ];

  Future<void> _callPhone(String number) async {
    String dial = number.replaceAll(RegExp(r'[^0-9]'), '');
    Uri uri = Uri(scheme: 'tel', path: dial);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _onTabTap(int index) {
    if (index == 2) return;
    Widget page = index == 0
        ? SubAHomeUi()
        : index == 1
            ? SubBHomeUi()
            : SubDHomeUi();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    double scale =
        (MediaQuery.of(context).size.width / 360).clamp(0.85, 1.15);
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
              'สายด่วน\nธนาคาร',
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
        currentIndex: 2,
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
