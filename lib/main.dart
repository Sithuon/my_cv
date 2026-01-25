// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // Add this import for scrolling fix
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyCVPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyCVPage extends StatefulWidget {
  const MyCVPage({super.key, required this.title});

  final String title;

  @override
  State<MyCVPage> createState() => _MyCVPageState();
}

class _MyCVPageState extends State<MyCVPage> {
  final phoeurnsithuon = AssetImage("PhoeurnSithuon_photo.png");

  // Keys for different sections
  final GlobalKey _myInformationKey = GlobalKey();
  final GlobalKey _myEducationKey = GlobalKey();
  final GlobalKey _myPublicationKey = GlobalKey();
  final GlobalKey _myDissertationKey = GlobalKey();
  final GlobalKey _mySkillKey = GlobalKey();
  final GlobalKey _myExperienceKey = GlobalKey();
  final GlobalKey _myMessageKey = GlobalKey();

  // Check if screen is mobile (width < 600px)
  bool get isMobile {
    final data = MediaQueryData.fromView(WidgetsBinding.instance.window);
    return data.size.width < 600;
  }

  // Helper for mobile info rows
  Widget _buildMobileInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper for desktop table rows
  Widget _buildDesktopTableRow(IconData icon, String label, String value) {
    return Table(
      border: TableBorder.all(),
      children: [
        TableRow(
          children: [
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon),
                  SizedBox(width: 8),
                  Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Center(
                child:
                    Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Helper for responsive text size
  double _getResponsiveFontSize(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 400) return 12;
    if (width < 600) return 14;
    return 16;
  }

  // Function to scroll to a section
  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Curriculum Vitae"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 97, 114, 76),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: isMobile ? 25 : 30,
                    backgroundImage: phoeurnsithuon,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Phoeurn Sithuon",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Telecommunication Engineer",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 12 : 14,
                    ),
                  ),
                ],
              ),
            ),
            // Navigation items
            ListTile(
              title: Text("My information"),
              leading: Icon(Icons.info),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myInformationKey);
              },
            ),
            ListTile(
              title: Text("My education"),
              leading: Icon(Icons.school),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myEducationKey);
              },
            ),
            ListTile(
              title: Text("My publication"),
              leading: Icon(Icons.article),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myPublicationKey);
              },
            ),
            ListTile(
              title: Text("My dissertation"),
              leading: Icon(Icons.description),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myDissertationKey);
              },
            ),
            ListTile(
              title: Text("My skill"),
              leading: Icon(Icons.code),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_mySkillKey);
              },
            ),
            ListTile(
              title: Text("My experience"),
              leading: Icon(Icons.work),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myExperienceKey);
              },
            ),
            Divider(),
            ListTile(
              title: Text("My social links"),
              leading: Icon(Icons.link),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myMessageKey);
              },
            ),
          ],
        ),
      ),
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.stylus,
            PointerDeviceKind.trackpad,
            PointerDeviceKind.unknown,
          },
        ),
        child: SingleChildScrollView(
          physics:
              BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 8.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Introduction - IMPROVED VERSION
                Card(
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: isMobile ? 16 : 20),
                  child: Padding(
                    padding: EdgeInsets.all(isMobile ? 12 : 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMobile)
                          Row(
                            children: [
                              Icon(Icons.person_pin,
                                  color: Colors.blue, size: 24),
                              SizedBox(width: 8),
                              Text(
                                "Introduction",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        if (!isMobile) SizedBox(height: 8),
                        Text(
                          "Currently studying 4th year in department of Telecommunication "
                          "and Network Engineering at Institute of Technology of Cambodia. "
                          "Experienced in front-end and back-end development using JavaFX framework "
                          "and Java programming language, Mobile Application development using Flutter. "
                          "Skilled in building responsive and user-friendly mobile applications. "
                          "Strong problem-solving abilities and a passion for learning new technologies.",
                          style: TextStyle(
                            fontSize: _getResponsiveFontSize(context),
                            height: 1.5,
                          ),
                          textAlign:
                              isMobile ? TextAlign.left : TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: isMobile ? 16 : 20),

                // MY INFORMATION SECTION
                Container(
                  key: _myInformationKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section header
                      Row(
                        children: [
                          Icon(Icons.info,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My information",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

                      // Profile photo
                      Center(
                        child: Container(
                          width: isMobile ? 120 : 150,
                          height: isMobile ? 120 : 150,
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image(
                              image: phoeurnsithuon,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Responsive info rows
                      if (isMobile)
                        Column(
                          children: [
                            _buildMobileInfoRow(
                                Icons.person, "Name", "Phoeurn Sithuon"),
                            Divider(),
                            _buildMobileInfoRow(
                                Icons.cake, "Date of Birth", "**/**/2004"),
                            Divider(),
                            _buildMobileInfoRow(Icons.location_city, "Address",
                                "7 Maraka, Phnom Penh, Cambodia"),
                            Divider(),
                            _buildMobileInfoRow(
                                Icons.phone, "Phone", "+855 88 31 52 641"),
                            Divider(),
                            _buildMobileInfoRow(Icons.email, "Email",
                                "sithuonphoeurn@gmail.com"),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildDesktopTableRow(
                                Icons.person, "Name : ", "Phoeurn Sithuon"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(
                                Icons.cake, "Date of Birth : ", "**/**/2004"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.location_city,
                                "Address : ", "7 Maraka, Phnom Penh, Cambodia"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.phone,
                                "Phone Number : ", "+855 88 31 52 641"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.email, "Email : ",
                                "sithuonphoeurn@gmail.com"),
                          ],
                        ),

                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // MY EDUCATION SECTION
                Container(
                  key: _myEducationKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.school,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My education",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Education item 1
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Institute of Technology of Cambodia (ITC)",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "2022 - Present",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Institute of Technology of Cambodia (ITC)",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "2022 - Present",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Bachelor of Engineering in Telecommunication and Network Engineering",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      // Education item 2
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Youth Ability and Skill Development Training Center",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "01/09-01/12/23",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Youth Ability and Skill Development Training Center",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "01/09-01/12/23",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Graphic Designer ==> (Photoshop, Illustrator tools training)",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      // Education item 3
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Komrieng High School",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "2019 - 2022",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Komrieng High School",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      "2019 - 2022",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "General Knowledge, Science, Mathematics, ICT",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // MY SKILL SECTION
                Container(
                  key: _mySkillKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.code,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My skill",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Language Skills
                      if (isMobile)
                        Card(
                          elevation: 3,
                          margin: EdgeInsets.symmetric(vertical: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 12 : 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.language, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      "Language Skills",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Padding(
                                  padding: EdgeInsets.only(left: 32),
                                  child: Text(
                                    "• Khmer (Native)\n• English (Good)\n• French (Basic)",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Table(
                          border: TableBorder.all(),
                          children: [
                            TableRow(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.language),
                                      SizedBox(width: 8),
                                      Text("Language Skills : ",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Text(
                                    "Khmer (Native), English (Good), French (Basic)",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      SizedBox(height: isMobile ? 10 : 15),

                      // Programming Skills
                      if (isMobile)
                        Card(
                          elevation: 3,
                          margin: EdgeInsets.symmetric(vertical: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 12 : 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.computer, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      "Programming",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Padding(
                                  padding: EdgeInsets.only(left: 32),
                                  child: Text(
                                    "• Flutter/Dart\n• Java/JavaFX\n• HTML/CSS (Basic)",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Table(
                          border: TableBorder.all(),
                          children: [
                            TableRow(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.computer),
                                      SizedBox(width: 8),
                                      Text("Programming : ",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Text(
                                    "Flutter/Dart\nJava/JavaFX\nHTML/CSS (Basic)",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // MY EXPERIENCE SECTION
                Container(
                  key: _myExperienceKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.work,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My experience",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      // Experience 1
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mobile App Developer",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.blue,
                                ),
                              ),
                              SizedBox(height: 4),
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Student Projects, Mini_Projects",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "2025 - Present",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Student Projects, Mini_Projects",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "2025 - Present",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Developed mobile applications using Flutter framework",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      // Experience 2
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Uninterrupted power supply (UPS) [Internship]",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.blue,
                                ),
                              ),
                              SizedBox(height: 4),
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "PowerCom Group Co., Ltd",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "06/07-06/10/25",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "PowerCom Group Co., Ltd",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "06/07-06/10/25",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Site visit, installation, maintenance, and repair of UPS systems",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      // Experience 3
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Java Developer",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.blue,
                                ),
                              ),
                              SizedBox(height: 4),
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Student Projects",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "2022 - 2023",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Student Projects",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "2022 - 2023",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Built applications using JavaFX framework (Employee Management System)",
                                style: TextStyle(fontSize: isMobile ? 13 : 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // MY PUBLICATION SECTION
                Container(
                  key: _myPublicationKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.book,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My publication",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Currently working on research projects in telecommunication and mobile development. "
                        "Expected to publish findings in 2025.",
                        style: TextStyle(
                            fontSize: _getResponsiveFontSize(context)),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // MY DISSERTATION SECTION
                Container(
                  key: _myDissertationKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.description,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My Dissertation/Final Year Project",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Currently in the planning phase for my final year project in Telecommunication "
                        "and Network Engineering at ITC. Expected to begin development in early 2026.",
                        style: TextStyle(
                            fontSize: _getResponsiveFontSize(context)),
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),

                // SOCIAL LINKS SECTION
                Container(
                  key: _myMessageKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.link,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "My social links",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      // GitHub link
                      GestureDetector(
                        onTap: () async {
                          final Uri url =
                              Uri.parse('https://github.com/Sithuon');
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          margin: EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 10 : 12),
                            child: Row(
                              children: [
                                Icon(Icons.code, size: isMobile ? 18 : 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "GitHub",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: isMobile ? 14 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "https://github.com/Sithuon",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: isMobile ? 12 : 14,
                                          decoration: TextDecoration.underline,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.open_in_new,
                                    size: 16, color: Colors.blue),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // LinkedIn link
                      GestureDetector(
                        onTap: () async {
                          final Uri url = Uri.parse(
                              'https://www.linkedin.com/in/phoeurn-sithuon-5a7941273/');
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          margin: EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 10 : 12),
                            child: Row(
                              children: [
                                Icon(Icons.business, size: isMobile ? 18 : 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "LinkedIn",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: isMobile ? 14 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "https://linkedin.com/in/phoeurn-sithuon",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: isMobile ? 12 : 14,
                                          decoration: TextDecoration.underline,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.open_in_new,
                                    size: 16, color: Colors.blue),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Facebook link
                      GestureDetector(
                        onTap: () async {
                          final Uri url = Uri.parse(
                              'https://web.facebook.com/sithounphoeurn');
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          margin: EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 10 : 12),
                            child: Row(
                              children: [
                                Icon(Icons.facebook, size: isMobile ? 18 : 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Facebook",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: isMobile ? 14 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "https://facebook.com/sithounphoeurn",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: isMobile ? 12 : 14,
                                          decoration: TextDecoration.underline,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.open_in_new,
                                    size: 16, color: Colors.blue),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Telegram link
                      GestureDetector(
                        onTap: () async {
                          final Uri url =
                              Uri.parse('https://t.me/Phoeurnsithuon');
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          margin: EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 10 : 12),
                            child: Row(
                              children: [
                                Icon(Icons.telegram, size: isMobile ? 18 : 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Telegram",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: isMobile ? 14 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        "https://t.me/Phoeurnsithuon",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: isMobile ? 12 : 14,
                                          decoration: TextDecoration.underline,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.open_in_new,
                                    size: 16, color: Colors.blue),
                              ],
                            ),
                          ),
                        ),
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
