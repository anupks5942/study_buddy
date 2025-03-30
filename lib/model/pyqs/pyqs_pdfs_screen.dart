import 'package:flutter/material.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rgpv_ify/view/chat_bot.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:url_launcher/url_launcher.dart';

class PYQ_pdfs_screen extends StatefulWidget {
  final String previous_path;
  final String code;
  const PYQ_pdfs_screen(
      {super.key, required this.previous_path, required this.code});

  @override
  State<PYQ_pdfs_screen> createState() => _PYQ_pdfs_screenState();
}

class _PYQ_pdfs_screenState extends State<PYQ_pdfs_screen> {
  List<Map<String, dynamic>> pdfData = [];
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  void getAllPdf1() async {
    // List of document IDs to query
    List<String> docIds = [
      FINAL_PATH + '2026_3', // Nov 2026
      FINAL_PATH + '2026_2', // Nov 2026
      FINAL_PATH + '2026_1', // June 2026
      FINAL_PATH + '2026_', // May 2026

      FINAL_PATH + '2025_3', // Nov 2025
      FINAL_PATH + '2025_2', // Nov 2025
      FINAL_PATH + '2025_1', // June 2025
      FINAL_PATH + '2025_', // May 2025

      FINAL_PATH + '2024_3', // Nov 2024
      FINAL_PATH + '2024_2', // Nov 2024
      FINAL_PATH + '2024_1', // June 2024
      FINAL_PATH + '2024_', // May 2024

      FINAL_PATH + '2023_3', // Dec 2023
      FINAL_PATH + '2023_2', // Nov 2023
      FINAL_PATH + '2023_1', // June 2023
      FINAL_PATH + '2023_', // May 2023

      FINAL_PATH + '2022_2', // Nov 2022
      FINAL_PATH + '2022_1', // Nov 2022
      FINAL_PATH + '2022_', // June 2022

      FINAL_PATH + '2020_1', // Dec 2020
      FINAL_PATH + '2020_', // Jun 2020

      FINAL_PATH + '2019_1', // Nov 2019
      FINAL_PATH + '2019_', // May 2019
    ];

    // Create a query that matches the document IDs
    var query = _firebaseFirestore
        .collection('pyq')
        .where(FieldPath.documentId, whereIn: docIds);

    // Execute the query
    final results = await query.get();

    // Map documents to data
    pdfData = results.docs.map((doc) => doc.data()).toList();
    pdfData = pdfData.reversed.toList();

    print(",,,,,,,,,,,,,,,,,,,,,,,,,," + pdfData.length.toString());
    setState(() {});
  }

  Future<void> getAllPdf() async {
    await FirebaseFirestore.instance
        .collection('pyq')
        .doc(FINAL_PATH)
        .snapshots()
        .listen((event) {
      setState(() {
        data['name'] = event.get("name");
        data['url'] = event.get("url");
      });
    });
  }

  @override
  void initState() {
    super.initState();
    getAllPdf();
    getAllPdf1();
    // demo();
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
            if (path[3] == 'Mathematics-II' &&
                (branch == 'CSE' || branch == 'EE')) {
              path[2] = 'First';
            }
            if (path[3] == 'Mathematics-I' &&
                (branch == 'CSE' || branch == 'EE')) {
              path[2] = 'Second';
            }
            if (path[3] == 'Mathematics-III') {
              path[1] = branch;
              // path[2]='Fourth';
            }
            if (path[3] == 'Energy & Environmental Engg.') {
              path[1] = branch;
              // path[2]='Fourth';
            }

            FINAL_PATH = '';
            path.removeLast();
            print(path);
          });
        }
      },
      child: Scaffold(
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
            " ${widget.code}",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              fontFamily: 'Google Sans',
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: pdfData.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 7,
                mainAxisSpacing: 5,
              ),
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: GestureDetector(
                    onTap: () {
                      getAllPdf();
                      getAllPdf1(); // doing function
                      // print(data['name']);
                      // print(data['url']);
                      print("FINAL PATHHHHHHHHHHHHH $FINAL_PATH");
                      // checkSubject(FINAL_PATH);
                      Navigator.of(context).push(MaterialPageRoute(
                          // builder: (context) => PdfDekha(pdfurl: data['url'])));
                          builder: (context) => PdfDekha(
                                pdfurl: pdfData[index]['url'],
                                year: pdfData[index]['name'],
                              )));
                      print(pdfData[index]['url']);

                      print("..........................." +
                          pdfData.length.toString());

                      if (pdfData[index]['url'].toString() ==
                          'https://firebasestorage.googleapis.com/v0/b/rgpv-ify-35398.appspot.com/o/pyq%2FAIML%2F3%2FIntro%2Fal-cd-302-introduction-to-probability-and-statistics-jun-2023%20(1).pdf?alt=media&token=a858abc4-260d-43f7-9ce5-d8abb76d74ce') {
                        AIjune = true;
                        print(
                            '$AIjune ............................................................................................');
                      }
                      if (pdfData[index]['url'].toString() ==
                          'https://firebasestorage.googleapis.com/v0/b/rgpv-ify-35398.appspot.com/o/pyq%2FAIML%2F4%2FIntro%2Fal-cd-401-introduction-to-discrete-structure-and-linear-algebra-nov-2023.pdf?alt=media&token=5fa17bb3-2384-4da1-aa9a-5e411c071e27') {
                        AInov = true;
                        print(
                            '$AInov ...............................................................................................');
                      }
                      if (pdfData[index]['url'].toString() ==
                          'https://firebasestorage.googleapis.com/v0/b/rgpv-ify-35398.appspot.com/o/pyq%2FCE%2F2%2FM2%2Fbt-202-mathematics-2-jun-2023.pdf?alt=media&token=829abcd9-d6e8-46e9-8c6d-3eb910ed4a13') {
                        M2 = true;
                        print(
                            '$M2 ...............................................................................................');
                      }
                    },
                    child: Container(
                      // padding: EdgeInsets.all(20),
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
                            //offset: Offset(5, 5),,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 7,
                              left: 0,
                              right: 0,
                            ),
                            child: Center(
                                child: Image.asset(
                              "assets/paper.png",
                              height: height * 0.12,
                            )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: 4,
                              left: 0,
                              right: 0,
                            ),
                            child: Text(
                              // selected_subject[index]['name']!.length > 20
                              //     ? selected_subject[index]['name']!
                              //             .substring(0, 20) +
                              //         " ..."
                              //     :
                              pdfData[index]['name'],
                              style: TextStyle(
                                fontSize: width * 0.045,
                                color: Theme.of(context).colorScheme.primary,
                                fontFamily: 'Google Sans',
                                // fontWeight: FontWeight.w400,
                                // // fontFamily: 'SourceSansPro',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class PdfDekha extends StatefulWidget {
  final String pdfurl;
  final String year;
  const PdfDekha({super.key, required this.pdfurl, required this.year});

  @override
  State<PdfDekha> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfDekha> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) async {
        setState(() {
          AIjune = false;
          AInov = false;
          M2 = false;
          print(path);
        });
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
        appBar: AppBar(
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    // builder: (context) => PdfDekha(pdfurl: data['url'])));
                    builder: (context) => ShowPDF()));
              },
              child: Text(
                (AIjune == true || AInov == true || M2 == true)
                    ? 'Solution'
                    : '',
                // 'Solution',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Google Sans',
                  fontSize: 15,
                  // fontWeight: FontWeight.bold,
                  // // fontFamily: 'Exo2',
                ),
              ),
            ),
          ],
          leading: GestureDetector(
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Provider.of<ThemeProvider>(context).themeData == lightMode
                  ? Colors.grey[200]
                  : null,
            ),
            onTap: () {
              Navigator.pop(context);
              AIjune = false;
              AInov = false;
              M2 = false;
            },
          ),
          // title: Text(widget.previous_path),
          // iconTheme: IconThemeData(color: Colors.white),
          toolbarHeight: 80,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            widget.year,
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white, fontFamily: 'Google Sans',
              // // // fontFamily: 'Quicksand',
              // // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        body: SfPdfViewer.network(
          // 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
          widget.pdfurl,
          key: _pdfViewerKey,
          pageSpacing: 10,
          canShowScrollStatus: true,
          enableDoubleTapZooming: true,
          enableTextSelection: false,
        ),
      ),
    );
  }
}

class ShowPDF extends StatefulWidget {
  // final String pdfurl;
  // final String unit;
  const ShowPDF({super.key});

  @override
  State<ShowPDF> createState() => _ShowPDFState();
}

class _ShowPDFState extends State<ShowPDF> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
            width: height * 0.07, // Adjust the width to make the image smaller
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
        toolbarHeight: height * 0.1,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(
          'Solution',
          style: TextStyle(
            fontSize: width * 0.06,
            fontWeight: FontWeight.bold,
            color: Colors.white, fontFamily: 'Google Sans',
            // // // fontFamily: 'Quicksand',
            // // fontFamily: 'Exo2',
          ),
        ),
        centerTitle: true,
      ),
      body: SfPdfViewer.network(
        // 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
        AIjune == true
            ? 'https://www.rgpvonline.com/be/al-cd-302-introduction-to-probability-and-statistics-jun-2023-solution.pdf'
            : AInov == true
                ? 'https://www.rgpvonline.com/be/al-cd-401-introduction-to-discrete-structure-and-linear-algebra-nov-2023-solution.pdf'
                : M2 == true
                    ? 'https://www.rgpvonline.com/be/bt-202-mathematics-2-jun-2023-solution.pdf'
                    : '',
        key: _pdfViewerKey,
        pageSpacing: 10,
        canShowScrollStatus: true,
        enableDoubleTapZooming: true,
        enableTextSelection: false,
      ),
    );
  }
}

// https://www.rgpvonline.com/be/al-cd-302-introduction-to-probability-and-statistics-jun-2023-solution.pdf                      ----------->solution
// https://www.rgpvonline.com/be/al-cd-401-introduction-to-discrete-structure-and-linear-algebra-nov-2023-solution.pdf           ----------->solution
// https://www.rgpvonline.com/be/bt-202-mathematics-2-jun-2023-solution.pdf                                                  ------------> solution
// https://www.rgpvonline.com/notes/al-405-machine-learning-notes-dt-080623.pdf                                                  ------------> notes
