import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUi extends StatelessWidget {
  const AboutUi({super.key});

  @override
  Widget build(BuildContext context) {
    final double scale = (MediaQuery.of(context).size.width / 360).clamp(
      0.85,
      1.15,
    );
    final double heroSize = 150 * scale;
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
            SizedBox(height: 16),
            Text(
              'ผู้จัดทำ',
              style: GoogleFonts.prompt(
                fontSize: 20 * scale,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12),
            Image(image: AssetImage('assets/images/sau_logo.png'), width: 200),
            SizedBox(height: 8),
            Text(
              'มหาวิทยาลัยเอเชียอาคเนย์',
              style: GoogleFonts.prompt(
                fontSize: 16 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 30),
            ClipOval(
              child: SizedBox(
                width: heroSize,
                height: heroSize,
                child: Image.asset('assets/images/me.jpg', fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 30),
            Text(
              'รหัสนักศึกษา: 6852D10001',
              style: GoogleFonts.prompt(
                fontSize: 16 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ชื่อ-สกุลนักศึกษา: นายชนะชัย พันสารคาม',
              style: GoogleFonts.prompt(
                fontSize: 16 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ชื่อสาขาวิชา: เทคโนโลยีดิจิทัลและนวัตกรรม',
              style: GoogleFonts.prompt(
                fontSize: 16 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'ชื่อคณะ: ศิลปศาสตร์และวิทยาศาสตร์',
              style: GoogleFonts.prompt(
                fontSize: 16 * scale,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
