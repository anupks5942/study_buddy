import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
// import 'package:flutter/widgets.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/themes/theme.dart';
// import 'package:rgpv_ify/model/subjects.dart';
import 'notes_pdfs_screen.dart';

class Notes_SubjectsScreeen extends StatefulWidget {
  final String previous_path;
  const Notes_SubjectsScreeen({super.key, required this.previous_path});

  @override
  State<Notes_SubjectsScreeen> createState() => _SubjectsScreeenState();
}

class _SubjectsScreeenState extends State<Notes_SubjectsScreeen> {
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
          toolbarHeight: height * 0.1,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "Subjects - ${branch} ${sem} sem",
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Google Sans',
              // // fontFamily: 'Quicksand',
              // // fontFamily: 'Exo2',
            ),
          ),
          centerTitle: true,
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: GridView.builder(
            itemCount: selected_subject.length,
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
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => Notes_pdfs_screen(
                          previous_path: selected_subject[index]['name']!,
                          code: selected_subject[index]['code']!,
                        ),
                      ),
                    );
                    path.add(selected_subject[index]['name']!);

                    // 3rd sem
                    if (path[3] == "Mathematics-III" && path[2] == "Third") {
                      // sahi
                      path[1] = "CE";
                    } else if (path[3] == "Mathematics-III" &&
                        path[2] == "Fourth") {
                      // sahi
                      path[1] = "CE";
                      path[2] = "Third";
                    }

                    if (path[3] == "Energy & Environmental Engg." &&
                        path[2] == "Fourth") {
                      path[1] = "CE";
                    } else if (path[3] == "Energy & Environmental Engg." &&
                        path[2] == "Third") {
                      path[1] = "CE";
                      path[2] = "Fourth";
                    }

                    if (path[1] == 'CSE' &&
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
                    } else if (path[1] == 'CSE' &&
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
                    // } else {
                    //   path.add(widget.text);
                    print(path);
                    print(FINAL_PATH);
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
                          // // offset: Offset(5, 5),,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            selected_subject[index]['code']!,
                            style: TextStyle(
                              fontSize: calculateFontSizeForCode(width),
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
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
                            selected_subject[index]['name']!,
                            style: TextStyle(
                              fontSize: calculateFontSizeForSubject(
                                  mediaQuery.size.width),
                              color: Theme.of(context).colorScheme.primary,
                              fontFamily: 'Google Sans',
                              // fontWeight: FontWeight.w400,
                              // fontFamily: 'SourceSansPro',
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        // Spacer()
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
