import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/tale.dart';

class TaleDetailScreen extends StatelessWidget {
  final Tale tale;

  const TaleDetailScreen({super.key, required this.tale});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, //ให้พื้นหลังอยู่หลัง AppBar ด้วย
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          tale.title,
          style: GoogleFonts.sacramento(
            fontWeight: FontWeight.bold,
            fontSize: 38,
            color: const Color.fromARGB(255, 143, 89, 8),
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // พื้นหลังเต็มจอ
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          //ชั้น gradient จาง ๆ ด้านบน
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [
                  Color.fromARGB(180, 255, 255, 255), // ขาวโปร่งๆ ด้านบน
                  Colors.transparent, // ค่อย ๆ จางไปเป็นโปร่งใส
                ],
              ),
            ),
          ),

          //เนื้อหาด้านใน
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 40),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Color.fromARGB(255, 143, 89, 8).withOpacity(0.6),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ผู้แต่ง
                  Text(
                    'ผู้แต่ง: ${tale.aut}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 183, 58, 108),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // แนวเรื่อง
                  Text(
                    'แนวเรื่อง: ${tale.genre}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 183, 58, 108),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // ตัวละครหลัก
                  Text(
                    'ตัวละครหลัก: ${tale.mainch}',
                    style: const TextStyle(
                      fontSize: 17,
                      color: Color.fromARGB(255, 183, 58, 108),
                    ),
                  ),
                  const Divider(
                    height: 30,
                    thickness: 1,
                    color: Color.fromARGB(255, 143, 89, 8),
                  ),

                  // เนื้อเรื่อง
                  Text(
                    tale.story,
                    textAlign: TextAlign.justify,
                    style: GoogleFonts.prompt(
                      fontSize: 18,
                      height: 1.6,
                      color: const Color.fromARGB(221, 60, 60, 60),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
