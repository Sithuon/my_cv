// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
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
      debugShowCheckedModeBanner: false,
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

  // Keys for different sections (for navigation)
  final GlobalKey _myInformationKey = GlobalKey();
  final GlobalKey _myEducationKey = GlobalKey();
  final GlobalKey _myPublicationKey = GlobalKey();
  final GlobalKey _myDissertationKey = GlobalKey();
  final GlobalKey _mySkillKey = GlobalKey();
  final GlobalKey _myExperienceKey = GlobalKey();
  final GlobalKey _myIntroductionKey = GlobalKey(); // Added for introduction
  // final GlobalKey _otherCertificateKey = GlobalKey();
  final GlobalKey _myMessageKey = GlobalKey();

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
                // mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: phoeurnsithuon,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Phoeurn Sithuon",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Telecommunication Engineer",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // Navigation items like in  image
            // Add Introduction to drawer navigation
            ListTile(
              title: Text("Introduction"),
              leading: Icon(Icons.person),
              onTap: () {
                Navigator.pop(context); // Close drawer
                _scrollToSection(_myIntroductionKey);
              },
            ),
            ListTile(
              title: Text("My information"),
              leading: Icon(Icons.info),
              onTap: () {
                Navigator.pop(context); // Close drawer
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
            // ListTile(
            //   title: Text("Other certificate"),
            //   leading: Icon(Icons.card_membership),
            //   onTap: () {
            //     Navigator.pop(context);
            //     _scrollToSection(_otherCertificateKey);
            //   },
            // ),

            Divider(),
            // Your original drawer items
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // INTRODUCTION SECTION WITH TITLE
              Container(
                key: _myIntroductionKey, // Key for navigation
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section header
                    Row(
                      children: [
                        Icon(Icons.person, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "Introduction",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),

                    // Introduction content
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Currently studying 4th year in department of Telecommunication"
                        " and Network Engineering at Institute of Technology of Cambodia."
                        " Experienced in font_end and back_end development using javafx framework"
                        " and java programming language, Mobile Application development by using Flutter. "
                        "Skilled in building responsive and user-friendly mobile applications."
                        " Strong problem-solving abilities and a passion for learning new technologies.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),

              // MY INFORMATION SECTION

              Container(
                key: _myInformationKey, // Key for navigation
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section header
                    Row(
                      children: [
                        Icon(Icons.info, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My information",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    // Profile photo table
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Image(
                              image: phoeurnsithuon,
                              width: 150,
                              height: 150,
                            ),
                          ),
                        ]),
                      ],
                    ),

                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.person),
                                        SizedBox(width: 4),
                                        Text("Name : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    )),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Phoeurn Sithuon",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.cake),
                                        SizedBox(width: 4),
                                        Text("Date of Birth : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    )),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("**/**/2004",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.location_city),
                                        SizedBox(width: 4),
                                        Text("Address : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    )),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("7 Maraka,Phnom Penh, Cambodia",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.phone),
                                        SizedBox(width: 4),
                                        Text("Phone Number : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    )),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("+855 88 31 52 641",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.email),
                                  SizedBox(width: 4),
                                  Text("Email : ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check_circle, color: Colors.green),
                                  SizedBox(width: 8),
                                  Text("sithuonphoeurn@gmail.com",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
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

              // MY EDUCATION SECTION

              Container(
                key: _myEducationKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.school, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My education",
                          style: TextStyle(
                            fontSize: 24,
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
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                "Bachelor of Engineering in Telecommunication and Network Engineering"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    // Education item 2
                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                "Graphic Designer ==> (Photoshop, Illustrator tools training)"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              Card(
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      Text("General Knowledge, Science, Mathematics, ICT"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40),

              // MY SKILL SECTION

              Container(
                key: _mySkillKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.code, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My skill",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.language),
                                      SizedBox(width: 4),
                                      Text("Language Skills : ",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                      "Khmer (Native),"
                                      " \nEnglish (Good),"
                                      " \nFrench (Basic)",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.computer),
                                      SizedBox(width: 4),
                                      Text("Programming : ",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 4),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                      "Flutter/Dart\nJava/JavaFX\nHTML/CSS(Basic)",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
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
                        Icon(Icons.work, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My experience",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Mobile App Developer",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                "Developed mobile applications using Flutter framework"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Uniterrupted power supply (UPS) [Internship]",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                "Site visit, installation, maintenance, and repair of UPS systems"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Java Developer",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                "Built applications using JavaFX framework(Employee Management System)"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),

              // Final year project and publication section

              Container(
                key: _myPublicationKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.book, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My publication",
                          style: TextStyle(
                            fontSize: 24,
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
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),

              Container(
                key: _myDissertationKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.description, color: Colors.blue),
                        SizedBox(width: 8),
                        Text(
                          "My Dissertation/Final Year Project",
                          style: TextStyle(
                            fontSize: 24,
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
                      style: TextStyle(fontSize: 16, height: 1.5),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),

              // Container(
              //   key: _otherCertificateKey,
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Row(
              //         children: [
              //           Icon(Icons.card_membership, color: Colors.blue),
              //           SizedBox(width: 8),
              //           Text(
              //             "Other certificate",
              //             style: TextStyle(
              //               fontSize: 24,
              //               fontWeight: FontWeight.bold,
              //               color: Colors.blue,
              //             ),
              //           ),
              //         ],
              //       ),
              //       SizedBox(height: 20),
              //       Text("Add your certificates here...",
              //           style: TextStyle(fontSize: 16)),
              //       SizedBox(height: 40),
              //     ],
              //   ),
              // ),

              // SOCIAL LINKS

              Container(
                key: _myMessageKey,
                child:
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                  Icon(Icons.link, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    "My social links",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ]),
              ),
              SizedBox(height: 20),

// GitHub link
              GestureDetector(
                onTap: () async {
                  final Uri url = Uri.parse('https://github.com/Sithuon');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.code),
                              SizedBox(width: 4),
                              Flexible(
                                child: Text("GitHub : ",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  "https://github.com/Sithuon",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

// LinkedIn link
              GestureDetector(
                onTap: () async {
                  final Uri url = Uri.parse(
                      'https://www.linkedin.com/in/phoeurn-sithuon-5a7941273/');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.business),
                              SizedBox(width: 4),
                              Flexible(
                                child: Text("LinkedIn : ",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  "https://www.linkedin.com/in/phoeurn-sithuon-5a7941273/",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

// Facebook link
              GestureDetector(
                onTap: () async {
                  final Uri url =
                      Uri.parse('https://web.facebook.com/sithounphoeurn');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.facebook),
                              SizedBox(width: 4),
                              Flexible(
                                child: Text("Facebook : ",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  "https://web.facebook.com/sithounphoeurn",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

// Telegram link
              GestureDetector(
                onTap: () async {
                  final Uri url = Uri.parse('https://t.me/Phoeurnsithuon');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.telegram),
                              SizedBox(width: 4),
                              Flexible(
                                child: Text("Telegram : ",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  "https://t.me/Phoeurnsithuon",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
