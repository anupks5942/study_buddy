// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/model/pyqs/pyqs_pdfs_screen.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:google_fonts/google_fonts.dart';

class PYQ_SubjectsScreen extends StatefulWidget {
  final String previous_path;
  const PYQ_SubjectsScreen({super.key, required this.previous_path});

  @override
  State<PYQ_SubjectsScreen> createState() => _PYQ_SubjectsScreenState();
}

class _PYQ_SubjectsScreenState extends State<PYQ_SubjectsScreen> {
  void generatePath() {
    for (String s in path) {
      FINAL_PATH += s + '_';
    }
    // FINAL_PATH=FINAL_PATH+".pdf";
    // FINAL_PATH=FINAL_PATH+"Unit1_";
    print("*******************" +
        FINAL_PATH +
        "**********************************");
  }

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
          path[1] = branch;
          print(path);
        });
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          // title: Text(widget.previous_path),
          leading: GestureDetector(
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Provider.of<ThemeProvider>(context).themeData == lightMode
                  ? Colors.grey[200]
                  : null,
            ),
            onTap: () {
              Navigator.pop(context);
              // setState(() {
              //   path.removeLast();
              //   print(path);
              // });
            },
          ),
          // iconTheme: IconThemeData(color: Colors.white),
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "Subjects - ${branch} ${sem} sem",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              fontFamily: 'Google Sans',
              color: Colors.white,
              // // fontFamily: 'Quicksand',
              // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        body: pyq_subject.length == 0
            ? Center(child: Image.asset("assets/not.png"))
            : Padding(
                padding: const EdgeInsets.all(15.0),
                child: GridView.builder(
                  itemCount: pyq_subject.length,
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
                          // path.add(pdf_subject[index]['name']!);
                          // print(path);
                          // generatePath();
                          // print(FINAL_PATH);
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              // builder: (context) => FetchPDF(docId: FINAL_PATH)),
                              builder: (context) => PYQ_pdfs_screen(
                                previous_path: pyq_subject[index]['name']!,
                                code: pyq_subject[index]['code']!,
                              ),
                            ),
                          );
                          path.add(pyq_subject[index]['name']!);

                          // 3rd sem
                          if (path[3] == "Mathematics-III" &&
                              path[2] == "Third") {
                            // sahi
                            path[1] = "CE";
                          } else if (path[3] == "Mathematics-III" &&
                              path[1] == "EE") {
                            // sahi
                            path[1] = "CSE";
                          }

                          if (path[3] == "Energy & Environmental Engg." &&
                              path[2] == "Fourth") {
                            path[1] = "CE";
                          } else if (path[3] ==
                                  "Energy & Environmental Engg." &&
                              path[1] == "EE") {
                            path[1] = "CSE";
                          }

                          if ((path[1] == 'CSE' || path[1] == 'EE') &&
                              path[2] == 'Second' &&
                              path[3] != 'Mathematics-II') {
                            path[1] = 'CE';
                            path[2] = 'First';
                          } else if (path[3] == 'Mathematics-II') {
                            path[1] = 'CE';
                            path[2] = 'Second';
                          }

                          if (path[3] == 'Mathematics-I') {
                            path[1] = 'CE';
                            path[2] = 'First';
                          } else if ((path[1] == 'CSE' || path[1] == 'EE') &&
                              path[2] == 'First' &&
                              path[3] != 'Mathematics-I') {
                            path[1] = 'CE';
                            path[2] = 'Second';
                          }
                          // for ECE, CE and ME
                          else if (path[2] == 'First' || path[2] == 'Second') {
                            path[1] = 'CE';
                          }

                          generatePath();
                          print(path);
                          print(FINAL_PATH);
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
                                spreadRadius: 9,
                                blurRadius: 10,
                                //offset: Offset(5, 5),,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.only(
                              //     top: 10,
                              //     left: 5,
                              //     right: 5,
                              //   ),
                              //   child: Center(
                              //     child:
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  pyq_subject[index]['code']!,
                                  style: TextStyle(
                                    fontSize: calculateFontSizeForCode(width),
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontFamily: 'Google Sans',
                                    // // fontFamily: 'Quicksand',
                                    // fontFamily: 'Exo2',
                                  ),
                                ),
                              ),
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 5,
                                  left: 7,
                                  right: 7,
                                  top: 7,
                                ),
                                child: Text(
                                  // selected_subject[index]['name']!.length > 20
                                  //     ? selected_subject[index]['name']!
                                  //             .substring(0, 20) +
                                  //         " ..."
                                  //     :
                                  pyq_subject[index]['name']!,

                                  style: TextStyle(
                                    // fontSize: calculateFontSizeForSubject(
                                    //     mediaQuery.size.width),
                                    fontSize: calculateFontSizeForSubject(
                                        mediaQuery.size.width),
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontFamily: 'Google Sans',
                                    // fontWeight: FontWeight.w400,
                                    // fontFamily: 'SourceSansPro'
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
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
