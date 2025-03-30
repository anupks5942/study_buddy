import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/model/constants.dart';
// import 'package:provider/provider.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:rgpv_ify/themes/theme.dart';
import 'package:rgpv_ify/view/chat_bot.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:rgpv_ify/widgets/search_in_pdf.dart';

class Notes_pdfs_screen extends StatefulWidget {
  final String previous_path;
  final String code;
  const Notes_pdfs_screen(
      {super.key, required this.previous_path, required this.code});

  @override
  State<Notes_pdfs_screen> createState() => _Notes_pdfs_screenState();
}

class _Notes_pdfs_screenState extends State<Notes_pdfs_screen> {
  List<Map<String, dynamic>> pdfData = [];
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  void getAllPdf1() async {
    List<String> docIds = [
      FINAL_PATH + 'Unit1_',
      FINAL_PATH + 'Unit2_',
      FINAL_PATH + 'Unit3_',
      FINAL_PATH + 'Unit4_',
      FINAL_PATH + 'Unit5_',
      FINAL_PATH + 'Unit6_',
      FINAL_PATH + 'Unit7_',
    ];

    // Create a query that matches the document IDs
    var query = _firebaseFirestore
        .collection('NOTES')
        .where(FieldPath.documentId, whereIn: docIds);

    // Execute the query
    final results = await query.get();

    // Map documents to data
    pdfData = results.docs.map((doc) => doc.data()).toList();

    print(",,,,,,,,,,,,,,,,,,,,,,,,,," + pdfData.length.toString());
    setState(() {});
  }

  Future<void> getAllPdf() async {
    await FirebaseFirestore.instance
        .collection('NOTES')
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

    // createFileOfPdfUrl().then((f) {
    //   setState(() {
    //     remotePDFpath = f.path;
    //   });
    // });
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
            if (path[3] == 'Mathematics-II' && branch == 'CSE') {
              path[2] = 'First';
            }
            if (path[3] == 'Mathematics-I' && branch == 'CSE') {
              path[2] = 'Second';
            }
            if (path[3] == 'Mathematics-III' && branch == 'CSE') {
              path[1] = branch;
              path[2] = 'Fourth';
            } else if (path[3] == 'Mathematics-III') {
              path[1] = branch;
              // path[2]='Fourth';
            }
            if (path[3] == 'Energy & Environmental Engg.' && branch == 'CSE') {
              path[1] = branch;
              path[2] = 'Third';
            } else if (path[3] == 'Energy & Environmental Engg.') {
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
                color:
                    Provider.of<ThemeProvider>(context).themeData == lightMode
                        ? Colors.grey[200]
                        : null,
              ),
              onTap: () {
                Navigator.pop(context);
              }),
          // iconTheme: IconThemeData(color: Colors.white),
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            " ${widget.code}",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              // color: Theme.of(context).colorScheme.primary,
              fontFamily: 'Google Sans',
              color: Colors.white,
              // // fontFamily: 'Quicksand',
              // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: GridView.builder(
            itemCount: pdfData.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 5,
            ),
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: GestureDetector(
                  onTap: () {
                    getAllPdf();
                    getAllPdf1(); // doing function
                    // print(data['name']);
                    // print(data['url']);
                    print("FINAL PATHHHHHHHHHHHHH $FINAL_PATH");
                    // checkSubject(FINAL_PATH);

                    // Navigator.of(context).push(MaterialPageRoute(
                    //     // builder: (context) => PdfDekha(pdfurl: data['url'])));
                    //     builder: (context) => PdfDekha(
                    //           pdfurl: pdfData[index]['url'],
                    //           unit: pdfData[index]['name'].substring(0, 7)!,
                    //         )));

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PDFScreen(
                          url: pdfData[index]['url'],
                          unit: pdfData[index]['name'].substring(0, 7)!,
                        ),
                      ),
                    );

                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => CustomSearchPdfViewer(
                    //       url: pdfData[index]['url'],
                    //       // unit: pdfData[index]['name'].substring(0, 7)!,
                    //     ),
                    //   ),
                    // );

                    print("..........................." +
                        pdfData.length.toString() +
                        "************************************");
                  },
                  child: Container(
                    // padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).buttonTheme.colorScheme?.surface,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey[200]!,
                          spreadRadius: 5,
                          blurRadius: 7,
                          // offset: Offset(5, 5),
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
                            "assets/book.png",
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
                            pdfData[index]['name'].substring(0, 7)!,
                            style: TextStyle(
                              fontSize: width * 0.045,
                              color: Theme.of(context).colorScheme.primary,
                              fontFamily: 'Google Sans',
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
    );
  }
}

class SearchResult {
  final int page;
  final double offset;

  SearchResult({required this.page, required this.offset});
}

class PDFScreen extends StatefulWidget {
  final String? url;
  final String? unit;

  PDFScreen({Key? key, this.url, this.unit}) : super(key: key);

  _PDFScreenState createState() => _PDFScreenState();
}

class _PDFScreenState extends State<PDFScreen> with WidgetsBindingObserver {
  final Completer<PDFViewController> _controller = Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  String remotePDFpath = "";
  PDFDoc? _pdfDoc;
  String searchText = "";
  List<int> searchResults = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    print(widget.url!);
    createFileOfPdfUrl().then((f) {
      setState(() {
        remotePDFpath = f.path;
        _loadPdf();
      });
    });
  }

  Future<void> _loadPdf() async {
    if (remotePDFpath.isNotEmpty) {
      _pdfDoc = await PDFDoc.fromPath(remotePDFpath);
    }
  }

  Future<void> _searchInPdf(String query) async {
    if (_pdfDoc != null) {
      List<int> results = [];
      for (int i = 1; i <= _pdfDoc!.length; i++) {
        String text = await _pdfDoc!.pageAt(i).text;
        if (text.toLowerCase().contains(query.toLowerCase())) {
          results.add(i - 1);
        }
      }
      setState(() {
        searchResults = results;
      });
    }
  }

  Future<int?> _showEnterPageDialog(BuildContext context) async {
    final _formKey = GlobalKey<FormState>();
    final _pageController = TextEditingController();

    return showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Enter page number"),
          content: Form(
            key: _formKey,
            child: TextFormField(
              keyboardType: TextInputType.number,
              controller: _pageController,
              decoration: InputDecoration(labelText: "Page number"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a page number";
                }
                final pageNumber = int.tryParse(value);
                if (pageNumber == null) {
                  return "Invalid page number";
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text("Go"),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pop(int.parse(_pageController.text));
                }
              },
            ),
          ],
        );
      },
    );
  }

  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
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
        actions: [
          FutureBuilder<PDFViewController>(
            future: _controller.future,
            builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
              if (snapshot.hasData) {
                return TextButton(
                  child: Text("Go to"),
                  onPressed: () async {
                    final pageNumber = await _showEnterPageDialog(context);
                    if (pageNumber != null) {
                      await snapshot.data!.setPage(pageNumber);
                    }
                  },
                );
              }
              return Container();
            },
          ),
        ],
        toolbarHeight: height * 0.1,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(
          widget.unit!,
          style: TextStyle(
            fontSize: width * 0.06,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Google Sans',
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          remotePDFpath.isNotEmpty
              ? PDFView(
                  filePath: remotePDFpath,
                  nightMode:
                      Provider.of<ThemeProvider>(context).themeData == darkMode,
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: false,
                  pageFling: true,
                  pageSnap: true,
                  defaultPage: currentPage!,
                  fitPolicy: FitPolicy.BOTH,
                  preventLinkNavigation: false,
                  onRender: (_pages) {
                    setState(() {
                      pages = _pages;
                      isReady = true;
                    });
                  },
                  onError: (error) {
                    setState(() {
                      errorMessage = error.toString();
                    });
                    print(error.toString());
                  },
                  onPageError: (page, error) {
                    setState(() {
                      errorMessage = '$page: ${error.toString()}';
                    });
                    print('$page: ${error.toString()}');
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    _controller.complete(pdfViewController);
                  },
                  onLinkHandler: (String? uri) {
                    print('goto uri: $uri');
                  },
                  onPageChanged: (int? page, int? total) {
                    print('page change: $page/$total');
                    setState(() {
                      currentPage = page;
                    });
                  },
                )
              : Center(child: CircularProgressIndicator()),
          errorMessage.isEmpty
              ? !isReady
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container()
              : Center(
                  child: Text(errorMessage),
                )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showSearchDialog();
        },
        child: Icon(Icons.search),
      ),
    );
  }

  void showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Search"),
          content: TextField(
            controller: searchController,
            decoration: InputDecoration(hintText: "Enter keyword"),
          ),
          actions: [
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text("Search"),
              onPressed: () {
                Navigator.of(context).pop();
                _searchInPdf(searchController.text);
              },
            ),
          ],
        );
      },
    );
  }
}
  final Completer<PDFViewController> _controller =
      Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  String remotePDFpath = "";

  @override
  void initState() {
    super.initState();
    print(widget.url!);
    createFileOfPdfUrl().then((f) {
      setState(() {
        remotePDFpath = f.path;
      });
    });
  }

  Future<File> createFileOfPdfUrl() async {
    Completer<File> completer = Completer();
    print("Start download file from internet!");
    try {
      final url = widget.url!;
      final filename = url.substring(url.lastIndexOf("/") + 1);
      var request = await HttpClient().getUrl(Uri.parse(url));
      var response = await request.close();
      var bytes = await consolidateHttpClientResponseBytes(response);
      var dir = await getApplicationDocumentsDirectory();
      print("Download files");
      print("${dir.path}/$filename");
      File file = File("${dir.path}/$filename");

      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }
    return completer.future;
  }

  Future<int?> _showEnterPageDialog(BuildContext context) async {
    final _formKey = GlobalKey<FormState>();
    final _pageController = TextEditingController();

    return showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Enter page number"),
          content: Form(
            key: _formKey,
            child: TextFormField(
              keyboardType: TextInputType.number,
              controller: _pageController,
              decoration: InputDecoration(labelText: "Page number"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter a page number";
                }
                final pageNumber = int.tryParse(value);
                if (pageNumber == null) {
                  return "Invalid page number";
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text("Go"),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pop(int.parse(_pageController.text));
                }
              },
            ),
          ],
        );
      },
    );
  }

  int _currentResultIndex = 0;
  List<SearchResult> _searchResults = [];

  var height, width;

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // FutureBuilder<PDFViewController>(
          //   future: _controller.future,
          //   builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
          //     if (snapshot.hasData) {
          //       return FloatingActionButton.extended(
          //         label: Text("Go to page"),
          //         onPressed: () async {
          //           final pageNumber = await _showEnterPageDialog(context);
          //           if (pageNumber != null) {
          //             await snapshot.data!.setPage(pageNumber);
          //           }
          //         },
          //       );
          //     }
          //     return Container();
          //   },
          // ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  // builder: (context) => PdfDekha(pdfurl: data['url'])));
                  builder: (context) => ChatScreen()));
            },
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                height: height *
                    0.07, // Adjust the height to make the image smaller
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
        ],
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
        actions: [
          // IconButton(
          //   icon: Icon(Icons.search),
          //   onPressed: () async {
          //     final searchText = _searchController.text;
          //     if (searchText.isNotEmpty) {
          //       final pdfViewController = await _controller.future;
          //       final results = await pdfViewController.searchText(searchText);
          //       setState(() {
          //         _searchResults = results;
          //         _currentResultIndex = 0;
          //       });
          //       if (results.isNotEmpty) {
          //         final firstResult = results.first;
          //         await pdfViewController.setPage(firstResult.page);
          //         await pdfViewController.(firstResult.offset);
          //       } else {
          //         ScaffoldMessenger.of(context).showSnackBar(
          //           SnackBar(content: Text('No results found')),
          //         );
          //       }
          //     }
          //   },
          // ),
          // IconButton(
          //   icon: Icon(Icons.navigate_next),
          //   onPressed: () async {
          //     if (_searchResults.isNotEmpty && _currentResultIndex < _searchResults.length - 1) {
          //       final pdfViewController = await _controller.future;
          //       setState(() {
          //         _currentResultIndex++;
          //       });
          //       final nextResult = _searchResults[_currentResultIndex];
          //       await pdfViewController.setPage(nextResult.page);
          //       await pdfViewController.scrollToOffset(nextResult.offset);
          //     }
          //   },
          // ),
          // IconButton(
          //   icon: Icon(Icons.navigate_before),
          //   onPressed: () async {
          //     if (_searchResults.isNotEmpty && _currentResultIndex > 0) {
          //       final pdfViewController = await _controller.future;
          //       setState(() {
          //         _currentResultIndex--;
          //       });
          //       final previousResult = _searchResults[_currentResultIndex];
          //       await pdfViewController.setPage(previousResult.page);
          //       await pdfViewController.scrollToOffset(previousResult.offset);
          //     }
          //   },
          // ),
          FutureBuilder<PDFViewController>(
            future: _controller.future,
            builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
              if (snapshot.hasData) {
                return TextButton(
                  child: Text("Go to"),
                  onPressed: () async {
                    final pageNumber = await _showEnterPageDialog(context);
                    if (pageNumber != null) {
                      await snapshot.data!.setPage(pageNumber);
                    }
                  },
                );
              }
              return Container();
            },
          ),
        ],
        toolbarHeight: height * 0.1,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text(
          widget.unit!,
          style: TextStyle(
            fontSize: width * 0.06,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Google Sans',
            // // fontFamily: 'Quicksand',
            // fontFamily: 'Exo2',
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          remotePDFpath.isNotEmpty
              ? PDFView(
                  filePath: remotePDFpath,
                  nightMode:
                      Provider.of<ThemeProvider>(context).themeData == darkMode,
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: false,
                  pageFling: true,
                  pageSnap: true,
                  defaultPage: currentPage!,
                  fitPolicy: FitPolicy.BOTH,
                  preventLinkNavigation: false,
                  onRender: (_pages) {
                    setState(() {
                      pages = _pages;
                      isReady = true;
                    });
                  },
                  onError: (error) {
                    setState(() {
                      errorMessage = error.toString();
                    });
                    print(error.toString());
                  },
                  onPageError: (page, error) {
                    setState(() {
                      errorMessage = '$page: ${error.toString()}';
                    });
                    print('$page: ${error.toString()}');
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    _controller.complete(pdfViewController);
                  },
                  onLinkHandler: (String? uri) {
                    print('goto uri: $uri');
                  },
                  onPageChanged: (int? page, int? total) {
                    print('page change: $page/$total');
                    setState(() {
                      currentPage = page;
                    });
                  },
                )
              : Center(child: CircularProgressIndicator()),
          errorMessage.isEmpty
              ? !isReady
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container()
              : Center(
                  child: Text(errorMessage),
                )
        ],
      ),
    );
  }
}

// class PdfDekha extends StatefulWidget {
//   final String pdfurl;
//   final String unit;
//   const PdfDekha({super.key, required this.pdfurl, required this.unit});

//   @override
//   State<PdfDekha> createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfDekha> {
//   final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

//   @override
//   void initState() {
//     super.initState();
//   }

//   var height, width;

//   @override
//   Widget build(BuildContext context) {
    // height = MediaQuery.of(context).size.height;
    // width = MediaQuery.of(context).size.width;
//     return Scaffold(
      // floatingActionButton: GestureDetector(
      //   onTap: () {
      //     Navigator.of(context).push(MaterialPageRoute(
      //         // builder: (context) => PdfDekha(pdfurl: data['url'])));
      //         builder: (context) => ChatScreen()));
      //   },
      //   child: Padding(
      //     padding: const EdgeInsets.all(15.0),
      //     child: Container(
      //       height:
      //           height * 0.07, // Adjust the height to make the image smaller
      //       width: height * 0.07, // Adjust the width to make the image smaller
      //       decoration: BoxDecoration(
      //         color: Theme.of(context).colorScheme.primary,
      //         borderRadius: BorderRadius.circular(35),
      //         boxShadow: [
      //           BoxShadow(
      //             color: Colors.grey.shade300,
      //             spreadRadius: 5,
      //             blurRadius: 7,
      //           )
      //         ],
      //       ),
      //       clipBehavior: Clip.none,
      //       child: Align(
      //         alignment: Alignment.center,
      //         child: Image.asset(
      //           'assets/gemini.png',
      //           height: height * 0.05, // Set a smaller height for the image
      //           width: height * 0.05,
      //           // height: 10,
      //           fit: BoxFit.cover,
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      // appBar: AppBar(
      //   leading: GestureDetector(
      //     child: Icon(
      //       Icons.arrow_back_ios_new,
      //       color: Provider.of<ThemeProvider>(context).themeData == lightMode
      //           ? Colors.grey[200]
      //           : null,
      //     ),
      //     onTap: () {
      //       Navigator.pop(context);
      //     },
      //   ),
      //   toolbarHeight: height * 0.1,
      //   backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      //   title: Text(
      //     widget.unit,
      //     style: TextStyle(
      //       fontSize: width * 0.06,
      //       fontWeight: FontWeight.bold,
      //       color: Colors.white,
      //       fontFamily: 'Google Sans',
      //       // // fontFamily: 'Quicksand',
      //       // fontFamily: 'Exo2',
      //     ),
      //   ),
      //   centerTitle: true,
      // ),
//       body: SfPdfViewer.network(
//         // 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
//         widget.pdfurl,
//         key: _pdfViewerKey,
//         pageSpacing: 10,
//         canShowScrollStatus: true,
//         enableDoubleTapZooming: true,
//         enableTextSelection: true,
//         enableHyperlinkNavigation: true,
//         // initialZoomLevel: 1.5,
//       ),
//     );
//   }
// }
