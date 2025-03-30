// import 'dart:io';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// class DemoScreen extends StatefulWidget {
//   const DemoScreen({super.key});

//   @override
//   State<DemoScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<DemoScreen> {
//   List<Map<String, dynamic>> pdfData = [];
//   final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

//   Future<String?> uploadPdf(String fileName, File file) async {
//     final reference =
//         FirebaseStorage.instance.ref().child("files/$fileName.pdf");
//     final uploadTask = reference.putFile(file);
//     await uploadTask.whenComplete(() {});
//     final downloadLink = await reference.getDownloadURL();
//     return downloadLink;
//   }

//   void pickFile() async {
//     final pickedFile = await FilePicker.platform
//         .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
//     if (pickedFile != null) {
//       String fileName = pickedFile.files[0].name;
//       File file = File(pickedFile.files[0].path!);
//       final downloadLink = uploadPdf(fileName, file);
//       await _firebaseFirestore
//           .collection('files')
//           .add({"name": fileName, "url": downloadLink});
//       print("pdf uploaded successfully");
//     }
//   }

//   void getAllPdf() async {
//     final results = await _firebaseFirestore.collection('files').get();
//     pdfData = results.docs.map((e) => e.data()).toList();
//     setState(() {});
//   }

//   @override
//   void initState() {
//     super.initState();
//     getAllPdf();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("PDFS"),
//       ),
//       body: GridView.builder(
//           itemCount: pdfData.length,
//           gridDelegate:
//               SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
//           itemBuilder: (context, index) {
//             return Padding(
//               padding: EdgeInsets.all(8),
//               child: InkWell(
//                 onTap: () {
//                   Navigator.of(context).push(MaterialPageRoute(
//                       builder: (context) =>
//                           PdfDekha(pdfurl: pdfData[index]['url'])));
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(border: Border.all()),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Icon(
//                         Icons.person,
//                         size: 30,
//                         color: Colors.amber,
//                       ),
//                       Text(
//                         pdfData[index]['name'],
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: Colors.red,
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           }),
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.upload_file),
//         onPressed: pickFile,
//       ),
//     );
//   }
// }

// class PdfDekha extends StatefulWidget {
//   final String pdfurl;
//   const PdfDekha({super.key, required this.pdfurl});

//   @override
//   State<PdfDekha> createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfDekha> {
//   // PDFDocument? document;

//   // void initPdf() async {
//   //   document = await PDFDocument.fromURL(widget.pdfurl);
//   //   setState(() {});
//   // }

//   // @override
//   // void initState() {
//   //   // TODO: implement initState
//   //   super.initState();
//   //   initPdf();
//   // }

//   final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text('Syncfusion Flutter PDF Viewer'),
//         actions: <Widget>[
//           IconButton(
//             icon: const Icon(
//               Icons.bookmark,
//               color: Colors.white,
//               semanticLabel: 'Bookmark',
//             ),
//             onPressed: () {
//               _pdfViewerKey.currentState?.openBookmarkView();
//             },
//           ),
//         ],
//       ),
//       body: SfPdfViewer.network(
//         // 'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
//         widget.pdfurl,
//         key: _pdfViewerKey,
//         pageSpacing: 12,
//         canShowScrollStatus: true,
//         enableDoubleTapZooming: true,
//         enableTextSelection: true,
//       ),
//     );
//   }
// }

// // class PDFScreen extends StatefulWidget {
// //   final String? path;

// //   PDFScreen({Key? key, this.path}) : super(key: key);

// //   _PDFScreenState createState() => _PDFScreenState();
// // }

// // class _PDFScreenState extends State<PDFScreen> with WidgetsBindingObserver {
// //   final Completer<PDFViewController> _controller =
// //       Completer<PDFViewController>();
// //   int? pages = 0;
// //   int? currentPage = 0;
// //   bool isReady = false;
// //   String errorMessage = '';

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Document"),
// //         actions: <Widget>[
// //           IconButton(
// //             icon: Icon(Icons.share),
// //             onPressed: () {},
// //           ),
// //         ],
// //       ),
// //       body: Stack(
// //         children: <Widget>[
// //           PDFView(
// //             filePath: widget.path,
// //             enableSwipe: true,
// //             swipeHorizontal: true,
// //             autoSpacing: false,
// //             pageFling: true,
// //             pageSnap: true,
// //             defaultPage: currentPage!,
// //             fitPolicy: FitPolicy.BOTH,
// //             preventLinkNavigation:
// //                 false, // if set to true the link is handled in flutter
// //             onRender: (_pages) {
// //               setState(() {
// //                 pages = _pages;
// //                 isReady = true;
// //               });
// //             },
// //             onError: (error) {
// //               setState(() {
// //                 errorMessage = error.toString();
// //               });
// //               print(error.toString());
// //             },
// //             onPageError: (page, error) {
// //               setState(() {
// //                 errorMessage = '$page: ${error.toString()}';
// //               });
// //               print('$page: ${error.toString()}');
// //             },
// //             onViewCreated: (PDFViewController pdfViewController) {
// //               _controller.complete(pdfViewController);
// //             },
// //             onLinkHandler: (String? uri) {
// //               print('goto uri: $uri');
// //             },
// //             onPageChanged: (int? page, int? total) {
// //               print('page change: $page/$total');
// //               setState(() {
// //                 currentPage = page;
// //               });
// //             },
// //           ),
// //           errorMessage.isEmpty
// //               ? !isReady
// //                   ? Center(
// //                       child: CircularProgressIndicator(),
// //                     )
// //                   : Container()
// //               : Center(
// //                   child: Text(errorMessage),
// //                 )
// //         ],
// //       ),
// //       floatingActionButton: FutureBuilder<PDFViewController>(
// //         future: _controller.future,
// //         builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
// //           if (snapshot.hasData) {
// //             return FloatingActionButton.extended(
// //               label: Text("Go to ${pages! ~/ 2}"),
// //               onPressed: () async {
// //                 await snapshot.data!.setPage(pages! ~/ 2);
// //               },
// //             );
// //           }

// //           return Container();
// //         },
// //       ),
// //     );
// //   }
// // }