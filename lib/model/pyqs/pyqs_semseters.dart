import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:rgpv_ify/model/constants.dart';
// import 'package:rgpv_ify/model/notes/notes_subjects_screen.dart';
import 'package:rgpv_ify/model/pyqs/pyqs_subjects_screen.dart';
// import 'package:rgpv_ify/widgets/button.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:google_fonts/google_fonts.dart';

class PYQSemesterScreen extends StatefulWidget {
  final String previous_path;
  const PYQSemesterScreen({super.key, required this.previous_path});

  @override
  State<PYQSemesterScreen> createState() => _PYQSemesterScreenState();
}

class _PYQSemesterScreenState extends State<PYQSemesterScreen> {
  void decideSem() {
    if (path.last == "First") {
      sem = "1st";
    } else if (path.last == "Second") {
      sem = "2nd";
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

  String current_path_for_sem = FINAL_PATH;

  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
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
          // title: Text(widget.previous_path),
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "Semesters - ${widget.previous_path}",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white, fontFamily: 'Google Sans',
              // // fontFamily: 'Quicksand',
              // fontFamily: 'arimo',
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
                    // MyButton(text: 'First', onPressed: PYQ_SubjectsScreen(previous_path: "First",)),
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "First"),
                          ),
                        );
                        path.add("First");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'st',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Second"),
                          ),
                        );
                        path.add("Second");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: '2',
                                  style: TextStyle(
                                    fontSize: width * 0.12,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Google Sans',
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'nd',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                    MaterialButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      // color: Colors.deepPurple[50],
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Third"),
                          ),
                        );
                        path.add("Third");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'rd',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Fourth"),
                          ),
                        );
                        path.add("Fourth");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Fifth"),
                          ),
                        );
                        path.add("Fifth");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Sixth"),
                          ),
                        );
                        path.add("Sixth");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Seventh"),
                          ),
                        );
                        path.add("Seventh");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // builder: (context) => widget.onPressed,
                            builder: (context) =>
                                PYQ_SubjectsScreen(previous_path: "Eigth"),
                          ),
                        );
                        path.add("Eigth");
                        print(path);
                        decideSem();
                        print(sem);
                        decide_PYQ_Subject();
                        // }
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
                              //offset: Offset(5, 5),,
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
                                    // // fontFamily: 'Quicksand',
                                    color: Theme.of(context)
                                        .buttonTheme
                                        .colorScheme
                                        ?.primary,
                                    // fontFamily: 'arimo',
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'th',
                                      style: TextStyle(
                                        fontSize: width * 0.07,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Google Sans',
                                        // // fontFamily: 'Quicksand',
                                        // color: Colors.black,
                                        // fontFamily: 'arimo',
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
                                  // // fontFamily: 'arimo',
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
