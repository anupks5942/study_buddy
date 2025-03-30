import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/model/constants.dart';
// import 'package:rgpv_ify/model/notes/notes_semseters.dart';
import 'package:rgpv_ify/model/syllabus/syllabus_semseters.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:rgpv_ify/widgets/button.dart';

class SyllabusMainScreen extends StatefulWidget {
  final String previous_path;
  const SyllabusMainScreen({super.key, required this.previous_path});

  @override
  State<SyllabusMainScreen> createState() => _SyllabusMainScreenState();
}

class _SyllabusMainScreenState extends State<SyllabusMainScreen> {
  void generatePath() {
    for (String s in path) {
      FINAL_PATH += s + '_';
    }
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
        if (path.isNotEmpty) {
          setState(() {
            // FINAL_PATH = '';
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
            ),
          ),
          centerTitle: true,
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // MyButton(text: 'CE', onPressed: SyllabusSemesterScreen(previous_path: "CE")),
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "AIML"),
                            ),
                          );
                          path.add("AIML");
                          print(path);
                          // generatePath();
                          // print(FINAL_PATH);
                          // decideSubject();
                          // }
                        },
                        child: Container(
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
                                // // offset: Offset(5, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  'assets/aiml.png',
                                  height: height * 0.18 - 15,
                                ),
                                Text(
                                  "AIML",
                                  style: TextStyle(
                                    fontSize: calculateFontSizeForBranch(
                                        mediaQuery.size.width),
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                      // MyButton(
                      //     text: 'CSE',
                      //     onPressed: SyllabusSemesterScreen(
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "CE"),
                            ),
                          );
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
                                spreadRadius: 9,
                                blurRadius: 10,
                                // offset: Offset(5, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "CSE"),
                            ),
                          );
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
                                spreadRadius: 9,
                                blurRadius: 10,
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "ECE"),
                            ),
                          );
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
                                spreadRadius: 9,
                                blurRadius: 10,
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "EE"),
                            ),
                          );
                          path.add("EE");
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
                                spreadRadius: 9,
                                blurRadius: 10,
                                // offset: Offset(5, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/ee.png',
                                  height: height * 0.18 - 15,
                                ),
                                Text(
                                  "EE",
                                  style: TextStyle(
                                    fontSize: calculateFontSizeForBranch(
                                        mediaQuery.size.width),
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "IOT"),
                            ),
                          );
                          path.add("IOT");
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
                                spreadRadius: 9,
                                blurRadius: 10,
                                // offset: Offset(5, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/iot.png',
                                  height: height * 0.18 - 15,
                                ),
                                Text(
                                  "IOT",
                                  style: TextStyle(
                                    fontSize: calculateFontSizeForBranch(
                                        mediaQuery.size.width),
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                      // MyButton(text: 'ECE', onPressed: SyllabusSemesterScreen(previous_path: "ECE")),

                      // MyButton(text: 'ME', onPressed: SyllabusSemesterScreen(previous_path: "ME")),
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
                              builder: (context) =>
                                  SyllabusSemesterScreen(previous_path: "ME"),
                            ),
                          );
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
                                spreadRadius: 9,
                                blurRadius: 10,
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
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
                SizedBox(
                  height: 56,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
