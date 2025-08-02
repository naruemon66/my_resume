import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Resume',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 130, 11, 83),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Resume'),
        backgroundColor: const Color.fromARGB(255, 179, 12, 95),
        foregroundColor: const Color.fromARGB(255, 234, 231, 208),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Card(
            color: const Color.fromARGB(255, 247, 179, 210),
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 90,
                    backgroundImage: AssetImage('assets/image/mypic.jpg'),
                  ),
                  const SizedBox(height: 20),

                  sectionTitle("ชื่อ-นามสกุล"),
                  boxedSectionContent("นางสาวนฤมล อุดมผล"),

                  sectionTitle("ภูมิลำเนา"),
                  boxedSectionContent("ม.9 ต.ท่าหมื่นราม อ.วังทอง จ.พิษณุโลก"),

                  sectionTitle("งานอดิเรก"),
                  boxedSectionContent("อ่านหนังสือ, วาดรูป, ฟังเพลง"),

                  const SizedBox(height: 20),

                  sectionTitle("ประวัติการศึกษา"),
                  const SizedBox(height: 10),
                  educationItem("ประถม", "โรงเรียนวัดท่าหมื่นราม", "2559"),
                  educationItem("มัธยมต้น", "โรงเรียนวัดท่าหมื่นราม", "2562"),
                  educationItem(
                    "มัธยมปลาย",
                    "โรงเรียนเตรียมอุดมศึกษา ภาคเหนือ",
                    "2565",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: GoogleFonts.prompt(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: const Color.fromARGB(255, 95, 8, 62),
        ),
      ),
    );
  }

  Widget boxedSectionContent(String content) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      padding: const EdgeInsets.all(12.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 243, 224),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Text(
        content,
        textAlign: TextAlign.center,
        style: GoogleFonts.prompt(fontSize: 16, color: Colors.black87),
      ),
    );
  }

  Widget educationItem(String level, String school, String year) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              "$level:",
              style: GoogleFonts.prompt(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 128, 7, 87),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  school,
                  style: GoogleFonts.prompt(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  "ปีที่จบ: $year",
                  style: GoogleFonts.prompt(
                    fontSize: 14,
                    color: const Color.fromARGB(255, 105, 104, 104),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
