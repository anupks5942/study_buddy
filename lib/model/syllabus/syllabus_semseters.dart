// import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/themes/theme.dart';
import 'package:rgpv_ify/view/chat_bot.dart';
// import 'package:rgpv_ify/model/syllabus/syllabus_pdfs_screen.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:rgpv_ify/widgets/button.dart';

class SyllabusSemesterScreen extends StatefulWidget {
  final String previous_path;
  const SyllabusSemesterScreen({super.key, required this.previous_path});

  @override
  State<SyllabusSemesterScreen> createState() => _SyllabusSemesterScreenState();
}

// class PDFRepository {
// final FirebaseFirestore _firestore = FirebaseFirestore.instance;

class _SyllabusSemesterScreenState extends State<SyllabusSemesterScreen> {
  List<Map<String, dynamic>> pdfData = [];
  List<String> docIds = [FINAL_PATH];

  // final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  void generatePath() {
    for (String s in path) {
      FINAL_PATH += s + '_';
    }
  }

  void decideSem() {
    if (path.last == "1st year") {
      sem = "1st year";
    } else if (path.last == "Third") {
      sem = "3rd";
    } else if (path.last == "Fourth") {
      sem = "4th";
    } else if (path.last == "Fifth") {
      sem = "5th";
    } else if (path.last == "Sixth") {
      sem = "6th";
    } else if (path.last == "Seventh") {
      sem = "7th";
    } else {
      sem = "8th";
    }
  }

  final FirebaseFirestore _firestore1 = FirebaseFirestore.instance;
  String url = '';

  Future<String> getPDFUrlById(String id) async {
    print('Looking for document: $id');
    DocumentSnapshot snapshot =
        await _firestore1.collection('SYLLABUS').doc(id).get();
    print(snapshot.data());

    if (snapshot.exists && snapshot.data() != null) {
      Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
      url = data['url'];
      return url;
    } else {
      throw Exception('Document with id $id does not exist');
    }
  }

  var height, width;
  // final pdfRep = PDFRepository();
  // late String url1;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) async {
        if (path.isNotEmpty) {
          setState(() {
            FINAL_PATH = '';
            path.removeLast();
            print(path);
          });
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          leading: GestureDetector(
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Provider.of<ThemeProvider>(context).themeData == lightMode
                  ? Colors.grey[200]
                  : null,
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          // iconTheme: IconThemeData(color: Colors.white),
          // title: Text(widget.previous_path),
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "Semesters - ${widget.previous_path}",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white, fontFamily: 'Google Sans',
              // fontFamily: 'Quicksand',
              // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // MyButton(text: 'First', onPressed: Syllabus_pdfs_screen(previous_path: "First",)),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("1st year");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print("FINAL PATHHHHHHHHHHHHH $FINAL_PATH");

                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => FetchPDF(
                              docId: 'Syllabus_AIML_1st year_',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.86,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '1',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'st  year',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "(I + II semester)",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // MyButton(
                    //     text: 'Third',
                    //     onPressed: Syllabus_pdfs_screen(
                    //       previous_path: "Third",
                    //     )),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("3rd sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print("FINAL PATHHHHHHHHHHHHH $FINAL_PATH");

                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '3',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'rd',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',

                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("4th sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print(FINAL_PATH);

                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '4',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',

                                        // fontFamily: 'Quicksand',

                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //   MyButton(
                    //       text: 'Fifth',
                    //       onPressed: Syllabus_pdfs_screen(
                    //         previous_path: "Fifth",
                    //       )),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("5th sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print(FINAL_PATH);

                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '5',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',

                                        // fontFamily: 'Quicksand',

                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("6th sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);

                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '6',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',

                                        // fontFamily: 'Quicksand',

                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("7th sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print(FINAL_PATH);
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '7',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',

                                        // fontFamily: 'Quicksand',

                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        path.add("8th sem");
                        print(path);
                        generatePath();
                        decideSem();
                        print(sem);
                        print(FINAL_PATH);
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => FetchPDF(
                                  docId: FINAL_PATH,
                                )));
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.17,
                        width: width * 0.37,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .buttonTheme
                              .colorScheme
                              ?.surface,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[200]!,
                              spreadRadius: 5,
                              blurRadius: 7,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '8',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    color: Provider.of<ThemeProvider>(context)
                                                .themeData !=
                                            lightMode
                                        ? Colors.grey[200]
                                        : Colors.grey[900],
                                    // fontFamily: 'Quicksand',

                                    // fontFamily: 'Exo2',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',

                                        // fontFamily: 'Quicksand',

                                        // fontFamily: 'Exo2',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "Semester",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'SourceSansPro',
                                  // // fontFamily: 'Exo2',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 56,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

class FetchPDF extends StatefulWidget {
  final String docId;

  const FetchPDF({required this.docId});

  @override
  State<FetchPDF> createState() => _FetchPDFState();
}

class _FetchPDFState extends State<FetchPDF> {
  String? name;
  String? url;
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  fetchPDF(String docId) async {
    DocumentSnapshot snapshot = await FirebaseFirestore.instance
        .collection('SYLLABUS')
        .doc(docId)
        .get();

    if (snapshot.data() != null) {
      Map<String, dynamic> pdfData = snapshot.data() as Map<String, dynamic>;

      setState(() {
        // name = pdfData['name'];
        url = pdfData['url'];
      });
    }
    // print(name);
    print(url);
  }

  @override
  void initState() {
    super.initState();
    fetchPDF(widget.docId);
  }

  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) async {
        if (path.isNotEmpty) {
          setState(() {
            FINAL_PATH = '';
            path.removeLast();
            print(path);
          });
        }
      },
      child: Scaffold(
        floatingActionButton: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
                // builder: (context) => PdfDekha(pdfurl: data['url'])));
                builder: (context) => ChatScreen()));
          },
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              height:
                  height * 0.07, // Adjust the height to make the image smaller
              width:
                  height * 0.07, // Adjust the width to make the image smaller
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    spreadRadius: 5,
                    blurRadius: 7,
                  )
                ],
              ),
              clipBehavior: Clip.none,
              child: Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/gemini.png',
                  height: height * 0.05, // Set a smaller height for the image
                  width: height * 0.05,
                  // height: 10,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        backgroundColor: Colors.black,
        appBar: AppBar(
          leading: GestureDetector(
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Provider.of<ThemeProvider>(context).themeData == lightMode
                  ? Colors.grey[200]
                  : null,
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          // title: Text(widget.previous_path),
          // iconTheme: IconThemeData(color: Colors.white),
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "${path[0]} - ${path[2]}",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Google Sans',
              // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        body: url != null
            ? SfPdfViewer.network(
                url!,
                key: _pdfViewerKey,
                pageSpacing: 10,
                canShowScrollStatus: true,
                enableDoubleTapZooming: true,
                enableTextSelection: false,
                canShowPageLoadingIndicator: true,
                enableHyperlinkNavigation: true,
                // canShowPageLoadingIndicator: false,
              )
            : null,
      ),
    );
  }
}
