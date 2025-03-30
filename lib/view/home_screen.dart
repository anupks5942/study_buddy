import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/model/notes/notes_main_screen.dart';
import 'package:rgpv_ify/model/pyqs/pyqs_main_screen.dart';
import 'package:rgpv_ify/model/syllabus/syllbus_main_screen.dart';
import 'package:rgpv_ify/themes/theme.dart';
import 'package:rgpv_ify/view/notification.dart';
import 'package:rgpv_ify/view/chat_bot.dart';
import 'package:rgpv_ify/view/feedback.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:url_launcher/url_launcher.dart';
import '../model/container_builder.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var height, width;
  bool seen = false;

  List screens = [
    NotesMainScreen(
      previous_path: "Notes",
    ),
    SyllabusMainScreen(
      previous_path: "Syllabus",
    ),
    PYQMainScreen(
      previous_path: "PYQ",
    ),
  ];

  // final Uri _url = Uri.parse('https://study-buddy-download.web.app/');

  // Future<void> _launchUrl() async {
  //   launchUrl(_url);
  //   // if (!await launchUrl(_url)) {
  //   //   throw Exception('Could not launch $_url');
  //   // }
  //   // _incrementClickCount();
  // }

  int? documentCount; // Variable to store the count of documents

  @override
  void initState() {
    super.initState();
    fetchDocumentCount();
  }

  Future<void> fetchDocumentCount() async {
    // Get the collection reference
    CollectionReference collectionRef =
        FirebaseFirestore.instance.collection('notification');

    // Get the count of documents in the collection
    QuerySnapshot snapshot = await collectionRef.get();
    setState(() {
      documentCount = snapshot.size;
      print(documentCount);
    });
  }

  @override
  Widget build(BuildContext context) {
    height =
        MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top;
    width = MediaQuery.of(context).size.width;
    // print(height);
    // print(MediaQuery.of(context).padding.top);
    // print(MediaQuery.of(context).padding.bottom);
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.grey[300]!,
                  //     spreadRadius: 2,
                  //     blurRadius: 5,
                  //     // offset: Offset(5, 10),
                  //   )
                  // ],
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: IconButton(
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: Colors.black, // Change Custom Drawer Icon Color
                      size: 30,
                    ),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    tooltip:
                        MaterialLocalizations.of(context).openAppDrawerTooltip,
                  ),
                ),
              ),
            );
          },
        ),
        centerTitle: true,
        toolbarHeight: height * 0.1,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        iconTheme: IconThemeData(color: Colors.white),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            "Study Buddy",
            style: TextStyle(
              color: Colors.grey[200],
              fontSize: width * 0.08,
              fontWeight: FontWeight.w600,
              fontFamily: 'Google Sans',
            ),
            // textAlign: TextAlign.center,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  // builder: (context) => PdfDekha(pdfurl: data['url'])));
                  builder: (context) => ChatScreen()));
            },
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                height: height * 0.05,
                width: height * 0.05,
                // width: width,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(
                      35), // Half of height or width for full circle
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[300]!,
                      spreadRadius: 2,
                      blurRadius: 5,
                      // offset: Offset(5, 10),
                    )
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    'assets/gemini.png',
                    // color: Colors.black,
                    height: 30,
                    fit: BoxFit.cover, // Ensure image fills the container
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        width: width * 0.8,
        backgroundColor:
            Provider.of<ThemeProvider>(context).themeData == lightMode
                ? Colors.white
                : Colors.grey[800],
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).padding.top,
              color: Color.fromARGB(255, 24, 174, 199),
            ),
            Container(
              color: Color.fromARGB(255, 24, 174, 199),
              // constraints: BoxConstraints(maxWidth: width),
              height: height * 0.3,
              child: Center(
                child: Container(
                  // height: height * 0.4,
                  child: Image.asset(
                    'assets/final (1).jpg',
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[400]!,
                      spreadRadius: 2,
                      blurRadius: 5,
                      // offset: Offset(5, 10),
                    )
                  ],
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child:
                    Provider.of<ThemeProvider>(context).themeData != lightMode
                        ? Icon(
                            Icons.dark_mode_outlined,
                            color: Theme.of(context).colorScheme.surface,
                            // size: 20,
                          )
                        : Icon(
                            Icons.light_mode_outlined,
                            color: Theme.of(context).colorScheme.surface,
                            // size: 20,
                          ),
              ),
              title: Text(
                Provider.of<ThemeProvider>(context).themeData == lightMode
                    ? 'Light Mode'
                    : 'Dark Mode',
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'Google Sans',
                ),
              ),
              onTap: () {
                Provider.of<ThemeProvider>(context, listen: false)
                    .toggleTheme();
              },
            ),
            ListTile(
              leading: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[400]!,
                      spreadRadius: 2,
                      blurRadius: 5,
                      // offset: Offset(5, 10),
                    )
                  ],
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Icon(
                  Icons.feedback_outlined,
                  color:
                      Provider.of<ThemeProvider>(context).themeData != lightMode
                          ? Colors.black
                          : Colors.blue,
                  size: 20,
                ),
              ),
              title: Text(
                'Feedback',
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'Google Sans',
                ),
              ),
              onTap: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => FeedbackForm()));
              },
            ),
            ListTile(
              leading: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[400]!,
                      spreadRadius: 2,
                      blurRadius: 5,
                      // offset: Offset(5, 10),
                    )
                  ],
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Icon(
                  Icons.notifications,
                  color:
                      Provider.of<ThemeProvider>(context).themeData != lightMode
                          ? Colors.black
                          : Colors.blue,
                  size: 20,
                ),
              ),
              title: Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'Google Sans',
                ),
              ),
              trailing: !seen
                  ? Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey[400]!,
                            spreadRadius: 2,
                            blurRadius: 5,
                            // offset: Offset(5, 10),
                          )
                        ],
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          '$documentCount',
                          style: TextStyle(
                            color:
                                Provider.of<ThemeProvider>(context).themeData !=
                                        lightMode
                                    ? Colors.black
                                    : Colors.blue,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    )
                  : null,
              onTap: () {
                setState(() {
                  seen = true;
                });
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => NotiScreen()));
              },
            ),
            // ListTile(
            //   leading: Container(
            //     height: 30,
            //     width: 30,
            //     decoration: BoxDecoration(
            //       border: Border.all(
            //         color: Colors.white,
            //         width: 2,
            //       ),
            //       boxShadow: [
            //         BoxShadow(
            //           color: Colors.grey[400]!,
            //           spreadRadius: 2,
            //           blurRadius: 5,
            //           // offset: Offset(5, 10),
            //         )
            //       ],
            //       borderRadius: BorderRadius.circular(50),
            //       color: Colors.white,
            //     ),
            //     child: Icon(
            //       Icons.link,
            //       color:
            //           Provider.of<ThemeProvider>(context).themeData != lightMode
            //               ? Colors.black
            //               : Colors.blue,
            //       size: 20,
            //     ),
            //   ),
            //   title: Text(
            //     'Go to our website',
            //     style: TextStyle(
            //       fontSize: 15,
            //       fontFamily: 'Google Sans',
            //     ),
            //   ),
            //   onTap: _launchUrl,
            // ),
            ListTile(
              leading: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey[400]!,
                      spreadRadius: 2,
                      blurRadius: 5,
                      // offset: Offset(5, 10),
                    )
                  ],
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                ),
                child: Icon(Icons.share,
                    size: 20,
                    color: Provider.of<ThemeProvider>(context).themeData !=
                            lightMode
                        ? Colors.black
                        : Colors.blue),
              ),
              title: Text(
                'Share app',
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'Google Sans',
                ),
              ),
              onTap: () async {
                final urlPreview = 'https://study-buddy-download.web.app';
                await Share.share(
                    'Download your Study Buddy app now!!! \n\n$urlPreview');
              },
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Made with ',
                    style: GoogleFonts.montserrat(
                      fontSize: width * 0.04,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(
                    Icons.favorite_rounded,
                    color: Colors.red,
                    size: 20.0,
                  ),
                  Text(
                    ' by Flutter',
                    style: GoogleFonts.montserrat(
                      fontSize: width * 0.04,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * 0.07,
            )
          ],
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ClipPath(
            clipper: MyClipper(),
            child: Container(
              // padding: EdgeInsets.only(top: 40),
              height: height * 0.45,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
          Column(
            children: [
              // SizedBox(height: height * 0.05),
              // GestureDetector(
              //   onTap: () => showPopover(
              //     context: context,
              //     bodyBuilder: (context) => MenuItems(),
              //     width: 200,
              //     height: 200,
              //     backgroundColor: Colors.deepPurple[200]!,
              //     direction: PopoverDirection.bottom,
              //   ),
              //   child: Icon(
              //     Icons.more_vert,
              //     color: Colors.white,
              //     size: 30,
              //   ),
              // ),
              // Container(
              //   // width: width * 0.3,
              //   height: height * 0.1,
              //   child: Text(
              //     "Study\nBuddy",
              //     style: GoogleFonts.arimo(
              //       color: Colors.white,
              //       fontSize: 0.03 * mediaQuery.size.height,
              //       fontWeight: FontWeight.w600,
              //     ),
              //     textAlign: TextAlign.center,
              //   ),
              // ),
              SizedBox(
                height: height * 0.075,
              ),
              Center(
                child: Container(
                  height: height * 0.6, //fixed
                  // color: Colors.black,
                  child: Image.asset(
                    "assets/boy-removebg-preview.png",
                    // height: 0.7,
                  ),
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => screens[0]));
                      path.clear();
                      path.add(model[0].title);
                      print(path);
                    },
                    child: Container(
                      height: height * 0.15,
                      width: width * 0.29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color:
                            Theme.of(context).buttonTheme.colorScheme?.surface,
                        // color: Color.fromARGB(255, 75, 146, 255),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey[300]!,
                            spreadRadius: 5,
                            blurRadius: 7,
                            // offset: Offset(5, 10),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            "assets/notes-removebg-preview.png",
                            height: height * 0.09,
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "NOTES",
                              style: TextStyle(
                                fontSize: calculateFontSize(width),
                                fontWeight: FontWeight.w600,
                                color: Provider.of<ThemeProvider>(context)
                                            .themeData ==
                                        lightMode
                                    ? Color.fromARGB(255, 75, 146, 255)
                                    : Colors.grey[200],
                                fontFamily: 'Google Sans',
                              ),
                              maxLines: 1,
                            ),
                            // ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => screens[1]));
                      path.clear();
                      path.add(model[1].title);
                      print(path);
                    },
                    child: Container(
                      height: height * 0.15,
                      width: width * 0.29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context)
                            .buttonTheme
                            .colorScheme
                            ?.surface,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey[300]!,
                            spreadRadius: 5,
                            blurRadius: 7,
                            // offset: Offset(5, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            "assets/logo1.jpg",
                            height: height * 0.1,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2.0),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                "SYLLABUS",
                                style: TextStyle(
                                  // fontSize: 40,
                                  fontSize: calculateFontSize(width),
                                  fontWeight: FontWeight.w600,
                                  color: Provider.of<ThemeProvider>(context)
                                              .themeData ==
                                          lightMode
                                      ? Color.fromARGB(255, 75, 146, 255)
                                      : Colors.grey[200],
                                  fontFamily: 'Google Sans',
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => screens[2]));
                      path.clear();
                      path.add(model[2].title);
                      print(path);
                    },
                    child: Container(
                      height: height * 0.15,
                      width: width * 0.29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context)
                            .buttonTheme
                            .colorScheme
                            ?.surface,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey[300]!,
                            spreadRadius: 5,
                            blurRadius: 7,
                            // offset: Offset(5, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            "assets/pyqs-removebg-preview.png",
                            height: height * 0.1,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2.0),
                            child: Text(
                              "PYQs",
                              style: TextStyle(
                                fontSize: calculateFontSize(width),
                                fontWeight: FontWeight.w600,
                                color: Provider.of<ThemeProvider>(context)
                                            .themeData ==
                                        lightMode
                                    ? Color.fromARGB(255, 75, 146, 255)
                                    : Colors.grey[200],
                                fontFamily: 'Google Sans',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.07,
              ),
            ],
          )
        ],
      ),
    );
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 80);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
