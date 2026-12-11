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
  final phoeurnsithuon = AssetImage("assets/PhoeurnSithuon_photo.png");

  // Keys for different sections
  final GlobalKey _myInformationKey = GlobalKey();
  final GlobalKey _myEducationKey = GlobalKey();
  final GlobalKey _myPublicationKey = GlobalKey();
  final GlobalKey _myDissertationKey = GlobalKey();
  final GlobalKey _mySkillKey = GlobalKey();
  final GlobalKey _myExperienceKey = GlobalKey();
  final GlobalKey _myMessageKey = GlobalKey();
  final GlobalKey _myReferenceKey = GlobalKey();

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
            ListTile(
              title: Text("Reference"),
              leading: Icon(Icons.person),
              onTap: () {
                Navigator.pop(context);
                _scrollToSection(_myReferenceKey);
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
                          "Final-year Telecommunication and Network Engineering student at the Institute of Technology of Cambodia (ITC), completing Year 5 in February 2027 and graduating in 2027. "
                          "Hands-on experience designing and configuring enterprise networks (VLAN, OSPF, ACL, DHCP) in Cisco Packet Tracer, with a strong base in wireless communications, switching and routing theory. "
                          "Completed 3-month internship at Powercom Group Co., Ltd in UPS maintenance and technical reporting. "
                          "Quick learner who writes clear technical reports and works well in a team.",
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
                                Icons.cake, "Date of Birth", "03 September 2004"),
                            Divider(),
                            _buildMobileInfoRow(Icons.location_city, "Address",
                                "Oukrouch Village, Boeung Roeng Commune, Komrieng District, Battambang Province"),
                            Divider(),
                            _buildMobileInfoRow(
                                Icons.phone, "Phone", "+855 88 31 52 641"),
                            Divider(),
                            _buildMobileInfoRow(Icons.email, "Email",
                                "phoeurnsithuon@gmail.com"),
                            Divider(),
                            _buildMobileInfoRow(Icons.person, "Gender", "Male"),
                            Divider(),
                            _buildMobileInfoRow(Icons.flag, "Nationality", "Khmer"),
                            Divider(),
                            _buildMobileInfoRow(Icons.favorite, "Marital Status", "Single"),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _buildDesktopTableRow(
                                Icons.person, "Name : ", "Phoeurn Sithuon"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(
                                Icons.cake, "Date of Birth : ", "03 September 2004"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.location_city,
                                "Address : ", "Oukrouch Village, Boeung Roeng Commune, Komrieng District, Battambang Province"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.phone,
                                "Phone Number : ", "+855 88 31 52 641"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.email, "Email : ",
                                "phoeurnsithuon@gmail.com"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.person, "Gender : ", "Male"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.flag, "Nationality : ", "Khmer"),
                            SizedBox(height: 8),
                            _buildDesktopTableRow(Icons.favorite, "Marital Status : ", "Single"),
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
                                "Telecommunication and Network Engineering — Year 5, completing February 2027\nRelevant courses: Wireless Communications, Information Theory, Network Security, IoT, Optical Communication, Routing and Switching",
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
                                "Completed Microsoft Word, Excel & PowerPoint course",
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
                                    "• Khmer (Native)\n• English (Intermediate - A2)",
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
                                    "Khmer (Native), English (Intermediate - A2)",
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
                                    "• Networking: VLANs, Inter-VLAN Routing, VLSM, OSPF, DHCP, DNS, ACLs\n• Tools: Cisco Packet Tracer\n• Programming: Flutter/Dart, ESP32 microcontroller basics\n• Design: Adobe Photoshop, Microsoft Office",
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
                                    "Networking: VLANs, Inter-VLAN Routing, VLSM, OSPF, DHCP, DNS, ACLs\nTools: Cisco Packet Tracer\nProgramming: Flutter/Dart, ESP32 microcontroller basics\nDesign: Adobe Photoshop, Microsoft Office",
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
                                "Designed and built a two-site enterprise network (HQ and Branch) in Cisco Packet Tracer using VLANs, VLSM subnetting, OSPF routing, HSRP backup, DHCP, DNS, and ACLs. Wrote full technical report on network design and CLI configurations.",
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
                                "Intern, UPS Team — Powercom Group Co., Ltd",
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
                                      "07 July 2025 – 06 October 2025 (3 months)",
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
                                      "Powercom Group Co., Ltd",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "07 July 2025 – 06 October 2025 (3 months)",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "• Joined senior technicians on client-site preventive maintenance of UPS systems at banks and network buildings\n• Checked UPS input/output voltage, current, frequency, and battery status; recorded readings in service reports\n• Helped replace UPS batteries (safe disconnecting, correct wiring, testing) and assisted with rectifier installation\n• Measured battery voltage with multimeter and Hioki digital insulation tester; supported testing/cleaning of UPS parts\n• Wrote technical internship report covering maintenance steps, test results, and lessons learned",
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
                                "Volunteer Football Coach",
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
                                      "Community Service",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Ongoing",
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
                                      "Community Service",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Ongoing",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Teaching football fundamentals to children; developing leadership, communication, and teamwork skills through sports coaching.",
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
                        "• Enterprise Network Design Project — Two-Site Network (HQ and Branch): Designed and built a network for two sites in Cisco Packet Tracer using VLANs, VLSM subnetting, OSPF routing, HSRP backup, DHCP, DNS, and ACLs. Wrote a full technical report explaining the network design, layout, and CLI settings.\n• Technical Internship Report: \"Uninterruptible Power Supply\" — covering UPS maintenance steps, test results, and lessons learned from 3-month internship at Powercom Group.\n• Delivered class presentations on networking and technical topics.",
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
                        "Final year project in Telecommunication and Network Engineering at ITC — currently in planning phase. "
                        "Expected to focus on network design, wireless communications, or IoT applications. "
                        "Development to begin in early 2026, completion by February 2027.",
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

                // REFERENCE SECTION
                Container(
                  key: _myReferenceKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person,
                              color: Colors.blue, size: isMobile ? 20 : 24),
                          SizedBox(width: 8),
                          Text(
                            "Reference",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Card(
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: EdgeInsets.all(isMobile ? 12 : 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dr. Sreng Sokchenda",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.blue,
                                ),
                              ),
                              SizedBox(height: 8),
                              if (isMobile)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Head of Department – Telecommunication and Network Engineering",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Institute of Technology of Cambodia",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "+855 12 407 910",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "sokchenda@itc.edu.kh",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                  ],
                                )
                              else
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Head of Department – Telecommunication and Network Engineering, Institute of Technology of Cambodia",
                                      style: TextStyle(fontSize: 14),
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.phone, size: 16),
                                        SizedBox(width: 8),
                                        Text("+855 12 407 910", style: TextStyle(fontSize: 14)),
                                        SizedBox(width: 16),
                                        Icon(Icons.email, size: 16),
                                        SizedBox(width: 8),
                                        Text("sokchenda@itc.edu.kh", style: TextStyle(fontSize: 14)),
                                      ],
                                    ),
                                  ],
                                ),
                            ],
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
