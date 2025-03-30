import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/model/notes/notes_semseters.dart';
import 'package:rgpv_ify/view/chat_bot.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:rgpv_ify/themes/theme.dart';
import 'package:provider/provider.dart';
// import 'package:rgpv_ify/widgets/button.dart';

class NotesMainScreen extends StatefulWidget {
  final String previous_path;
  const NotesMainScreen({super.key, required this.previous_path});

  @override
  State<NotesMainScreen> createState() => _NotesMainScreenState();
}

class _NotesMainScreenState extends State<NotesMainScreen> {
  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    final mediaQuery = MediaQuery.of(context);
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) async {
        setState(() {
          path.removeLast();
          print(path);
        });
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    // builder: (context) => PdfDekha(pdfurl: data['url'])));
                    builder: (context) => ShowPDF()));
              },
              child: Text(
                'AL405\nNotes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.04, fontFamily: 'Google Sans',
                  // fontWeight: FontWeight.bold,
                  // fontFamily: 'arimo',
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
            },
          ),
          toolbarHeight: height * 0.1,
          // iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            widget.previous_path,
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Google Sans',
              // fontFamily: 'Quicksand',
              // fontFamily: '',
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            children: [
              // const Text(
              //   'What is your Branch?',
              //   style: TextStyle(
              //     fontSize: 30,
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // MyButton(text: 'CE', onPressed: MySem(previous_path: "CE")),
                    GestureDetector(
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(15.0),
                      // ),
                      // color: Colors.deepPurple[50],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) => MySem(previous_path: "CE"),
                          ),
                        );
                        branch = 'CE';
                        path.add("CE");
                        print(path);
                        // generatePath();
                        // print(FINAL_PATH);
                        // decideSubject();
                        // }
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.2,
                        width: width * 0.4,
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
                              // offset: Offset(5, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                'assets/ce.png',
                                height: height * 0.18 - 15,
                              ),
                              Text(
                                "CE",
                                style: TextStyle(
                                  fontSize: calculateFontSizeForBranch(
                                      mediaQuery.size.width),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Google Sans',
                                  color: Theme.of(context).colorScheme.primary,
                                  // color: Colors.black
                                  // fontFamily: 'arimo',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // MyButton(
                    //     text: 'CSE',
                    //     onPressed: MySem(
                    //       previous_path: "CSE",
                    //     ))
                    GestureDetector(
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(15.0),
                      // ),
                      // // color: Colors.deepPurple[50],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) => MySem(previous_path: "CSE"),
                          ),
                        );
                        branch = 'CSE';
                        path.add("CSE");
                        print(path);
                        // generatePath();
                        // print(FINAL_PATH);
                        // decideSubject();
                        // }
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.2,
                        width: width * 0.4,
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
                              // offset: Offset(5, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/cs.png',
                                height: height * 0.18 - 15,
                              ),
                              Text(
                                "CSE",
                                style: TextStyle(
                                  fontSize: calculateFontSizeForBranch(
                                      mediaQuery.size.width),
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                  fontFamily: 'Google Sans',
                                  // fontFamily: 'Quicksand',
                                  // fontFamily: 'arimo',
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
                    // MyButton(text: 'ECE', onPressed: MySem(previous_path: "ECE")),
                    GestureDetector(
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(15.0),
                      // ),
                      // // color: Colors.deepPurple[50],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) => MySem(previous_path: "ECE"),
                          ),
                        );
                        branch = 'ECE';
                        path.add("ECE");
                        print(path);
                        // generatePath();
                        // print(FINAL_PATH);
                        // decideSubject();
                        // }
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.2,
                        width: width * 0.4,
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
                              // offset: Offset(5, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/ec.png',
                                height: height * 0.18 - 15,
                              ),
                              Text(
                                "ECE",
                                style: TextStyle(
                                  fontSize: calculateFontSizeForBranch(
                                      mediaQuery.size.width),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Google Sans',
                                  color: Theme.of(context).colorScheme.primary,
                                  // fontFamily: 'Quicksand',
                                  // fontFamily: 'arimo',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // MyButton(text: 'ME', onPressed: MySem(previous_path: "ME")),
                    GestureDetector(
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(15.0),
                      // ),
                      // color: Colors.deepPurple[50],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) => MySem(previous_path: "ME"),
                          ),
                        );
                        branch = 'ME';
                        path.add("ME");
                        print(path);
                        // generatePath();
                        // print(FINAL_PATH);
                        // decideSubject();
                        // }
                      },
                      child: Container(
                        // padding: EdgeInsets.all(20),
                        height: height * 0.2,
                        width: width * 0.4,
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
                              // offset: Offset(5, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/me.png',
                                height: height * 0.18 - 15,
                              ),
                              Text(
                                "ME",
                                style: TextStyle(
                                  fontSize: calculateFontSizeForBranch(
                                      mediaQuery.size.width),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Google Sans',
                                  color: Theme.of(context).colorScheme.primary,
                                  // fontFamily: 'Quicksand',
                                  // fontFamily: 'arimo',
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
            ],
          ),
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
      // backgroundColor: Colors.black,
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
          'AL405 - Notes',
          style: TextStyle(
            fontSize: width * 0.06,
            fontWeight: FontWeight.bold,
            fontFamily: 'Google Sans',
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SfPdfViewer.network(
        // 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
        'https://www.rgpvonline.com/notes/al-405-machine-learning-notes-dt-080623.pdf',
        key: _pdfViewerKey,
        pageSpacing: 7,
        canShowScrollStatus: true,
        enableDoubleTapZooming: true,
        enableTextSelection: false,
      ),
    );
  }
}
