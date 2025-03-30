import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/model/pyqs/pyqs_semseters.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:google_fonts/google_fonts.dart';

class PYQMainScreen extends StatefulWidget {
  final String previous_path;
  const PYQMainScreen({super.key, required this.previous_path});

  @override
  State<PYQMainScreen> createState() => _PYQMainScreenState();
}

class _PYQMainScreenState extends State<PYQMainScreen> {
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
            },
          ),
          toolbarHeight: height * 0.1,
          // iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            widget.previous_path,
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold, fontFamily: 'Google Sans',
              color: Colors.white,
              // fontFamily: 'Quicksand',
              // fontFamily: 'arimo',
            ),
          ),
          centerTitle: true,
        ),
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
                      // MyButton(text: 'CE', onPressed: PYQSemesterScreen(previous_path: "CE")),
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
                                  PYQSemesterScreen(previous_path: "AIML"),
                            ),
                          );
                          branch = 'AIML';
                          path.add("AIML");
                          print(path);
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
                                color: Colors.grey[200]!,
                                spreadRadius: 5,
                                blurRadius: 7,
                                //offset: Offset(5, 5),,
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
                                    fontFamily: 'Google Sans',
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                                  PYQSemesterScreen(previous_path: "CE"),
                            ),
                          );
                          branch = 'CE';
                          path.add("CE");
                          print(path);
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
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                                  PYQSemesterScreen(previous_path: "CSE"),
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
                                    fontFamily: 'Google Sans',
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                                  PYQSemesterScreen(previous_path: "ECE"),
                            ),
                          );
                          branch = 'ECE';
                          path.add("ECE");
                          print(path);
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
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                                  PYQSemesterScreen(previous_path: "EE"),
                            ),
                          );
                          branch = 'EE';
                          path.add("EE");
                          print(path);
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
                                    fontFamily: 'Google Sans',
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                                  PYQSemesterScreen(previous_path: "IOT"),
                            ),
                          );
                          branch = 'IOT';
                          path.add("IOT");
                          print(path);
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
                                    fontFamily: 'Google Sans',
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
                        // color: Colors.deepPurple[50],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              // builder: (context) => widget.onPressed,
                              builder: (context) =>
                                  PYQSemesterScreen(previous_path: "ME"),
                            ),
                          );
                          branch = 'ME';
                          path.add("ME");
                          print(path);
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
                                    color:
                                        Theme.of(context).colorScheme.primary,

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
