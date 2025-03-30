import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:rgpv_ify/model/constants.dart';
import 'package:rgpv_ify/themes/theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feedback Form',
      home: FeedbackForm(),
    );
  }
}

class FeedbackForm extends StatefulWidget {
  @override
  _FeedbackFormState createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _selectedBranch = 'AIML';
  String _selectedYear = 'First';
  final _feedbackController = TextEditingController();

  List<String> branches = ['AIML', 'CE', 'CSE', 'ECE', 'EE', 'IOT', 'ME'];
  List<String> years = ['First', 'Second', 'Third', 'Fourth'];

  @override
  void dispose() {
    _nameController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  bool _isSubmitting = false; // New variable to track submission state

  Future<void> _submitFeedback() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true; // Set _isSubmitting to true before submitting
      });

      final name = _nameController.text;
      final branch = _selectedBranch;
      final year = _selectedYear;
      final feedback = _feedbackController.text;

      try {
        await FirebaseFirestore.instance.collection('feedback').add({
          'name': name,
          'branch': branch,
          'year': year,
          'feedback': feedback,
          'timestamp': FieldValue.serverTimestamp(),
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Container(
              child: Text(
                'Feedback submitted successfully',
                style: TextStyle(
                  fontFamily: 'Google Sans',
                ),
              ),
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: EdgeInsets.all(20),
            duration: Duration(seconds: 5),
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          ),
        );
        _nameController.clear();
        _feedbackController.clear();
        setState(() {
          _selectedBranch = branch;
          _selectedYear = year;
          _isSubmitting =
              false; // Set _isSubmitting to false after successful submission
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to submit feedback',
              style: TextStyle(
                fontFamily: 'Google Sans',
              ),
            ),
          ),
        );
        setState(() {
          _isSubmitting =
              false; // Set _isSubmitting to false after failed submission
        });
      }
    }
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
            color: Provider.of<ThemeProvider>(context).themeData != lightMode
                ? Colors.grey[200]
                : Colors.grey[900],
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        toolbarHeight: height * 0.1,
        centerTitle: true,
        backgroundColor:
            Provider.of<ThemeProvider>(context).themeData == lightMode
                ? Colors.grey[100]
                : Colors.grey[900],
        title: Text(
          'Feedback Form',
          style: TextStyle(
            color: Provider.of<ThemeProvider>(context).themeData != lightMode
                ? Colors.grey[100]
                : Colors.grey[900],
            fontSize: 0.07 * width,
            fontWeight: FontWeight.w600,
            fontFamily: 'Google Sans',
          ),
        ),
      ),
      backgroundColor:
          Provider.of<ThemeProvider>(context).themeData == lightMode
              ? Colors.grey[100]
              : Colors.grey[900],
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: width * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextFormField(
                    controller: _nameController,
                    style: TextStyle(
                      color: Provider.of<ThemeProvider>(context).themeData !=
                              lightMode
                          ? Colors.grey[300]
                          : Color.fromARGB(255, 19, 19, 20),
                      fontFamily: 'Google Sans',
                      fontSize: 15,
                    ),
                    cursorColor:
                        Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.white
                            : Colors.black,
                    cursorHeight: 30,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      fillColor:
                          Provider.of<ThemeProvider>(context).themeData ==
                                  lightMode
                              ? Colors.grey[300]
                              : Colors.grey[800],
                      filled: true,
                      labelText: 'Name',
                      labelStyle: TextStyle(
                        fontSize: 15,
                        color: Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.grey[300]
                            : Color.fromARGB(255, 19, 19, 20),
                        fontFamily: 'Google Sans',
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10.0),
                Container(
                  clipBehavior: Clip.hardEdge,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(15)),
                  child: Menu(
                    // menuStyle: MenuStyle(
                    //   shape: MaterialStateProperty.all(),
                    // ),
                    width: width * 0.9,
                    enableSearch: false,
                    // errorText: 'Plea',
                    inputDecorationTheme: InputDecorationTheme(
                      fillColor:
                          Provider.of<ThemeProvider>(context).themeData ==
                                  lightMode
                              ? Colors.grey[300]
                              : Colors.grey[800],
                      filled: true,
                      border: InputBorder.none,
                    ),
                    label: Text(
                      'Branch',
                      style: TextStyle(
                        fontSize: 15,
                        color: Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.grey[300]
                            : Color.fromARGB(255, 19, 19, 20),
                        fontFamily: 'Google Sans',
                      ),
                    ),
                    onSelected: (value) => {
                      if (value != null)
                        {
                          setState(() {
                            _selectedBranch = value;
                          })
                        }
                    },
                    dropdownMenuEntries: [
                      DropdownMenuEntry(value: 'CE', label: 'CE'),
                      DropdownMenuEntry(value: 'CSE', label: 'CSE'),
                      DropdownMenuEntry(value: 'AIML', label: 'CSE - AIML'),
                      DropdownMenuEntry(value: 'IoT', label: 'CSE - IoT'),
                      DropdownMenuEntry(value: 'ECE', label: 'ECE'),
                      DropdownMenuEntry(value: 'EE', label: 'EE'),
                      DropdownMenuEntry(value: 'ME', label: 'ME'),
                    ],
                    textStyle: TextStyle(
                      fontSize: 15, // Change font size as needed
                      // color: Colors.black, // Change font color as needed
                      fontFamily: 'Google Sans', // Change font family as needed
                    ),
                  ),
                ),
                SizedBox(height: 10.0),
                Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    // border: Border.all(color: Colors.transparent),
                  ),
                  child: DropdownMenu(
                    width: width * 0.9,
                    enableSearch: false,
                    // errorText: 'Plea',
                    inputDecorationTheme: InputDecorationTheme(
                      fillColor:
                          Provider.of<ThemeProvider>(context).themeData ==
                                  lightMode
                              ? Colors.grey[300]
                              : Colors.grey[800],
                      filled: true,
                      border: InputBorder.none,
                    ),
                    label: Text(
                      'Year',
                      style: TextStyle(
                        fontSize: 15,
                        color: Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.grey[300]
                            : Color.fromARGB(255, 19, 19, 20),
                        fontFamily: 'Google Sans',
                      ),
                    ),
                    onSelected: (value) => {
                      if (value != null)
                        {
                          setState(() {
                            _selectedYear = value;
                          })
                        }
                    },
                    dropdownMenuEntries: [
                      DropdownMenuEntry(value: 'First', label: 'First'),
                      DropdownMenuEntry(value: 'Second', label: 'Second'),
                      DropdownMenuEntry(value: 'Third', label: 'Third'),
                      DropdownMenuEntry(value: 'Fourth', label: 'Fourth'),
                    ],
                    textStyle: TextStyle(
                      fontSize: 15, // Change font size as needed
                      // color: Colors.black, // Change font color as needed
                      fontFamily: 'Google Sans', // Change font family as needed
                    ),
                  ),
                ),
                SizedBox(height: 10.0),
                Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextFormField(
                    controller: _feedbackController,
                    minLines: 1,
                    maxLines: 6,
                    cursorColor:
                        Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.white
                            : Colors.black,
                    cursorHeight: 25,
                    style: TextStyle(
                      color: Provider.of<ThemeProvider>(context).themeData !=
                              lightMode
                          ? Colors.grey[300]
                          : Color.fromARGB(255, 19, 19, 20),
                      fontFamily: 'Google Sans',
                    ),
                    decoration: InputDecoration(
                      // contentPadding: EdgeInsets.all(50),
                      border: InputBorder.none,
                      fillColor:
                          Provider.of<ThemeProvider>(context).themeData ==
                                  lightMode
                              ? Colors.grey[300]
                              : Colors.grey[800],
                      filled: true,
                      hintText: 'Please give your valuable feedback',
                      hintStyle: TextStyle(
                        fontSize: 15,
                        // fontWeight: FontWeight.w100,
                        color: Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.grey[300]
                            : Colors.grey[600],
                        fontFamily: 'Google Sans',
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your feedback';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  // height: height * 0.12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    // color: Colors.grey[900],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Text(
                      "Please list your subjects above if you are in 5th to 8th semesters. 🤝",
                      style: TextStyle(
                        fontFamily: 'Google Sans',
                        color: Colors.red,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50.0),
                Center(
                  child: _isSubmitting // Check if _isSubmitting is true
                      ? CircularProgressIndicator() // Show CircularProgressIndicator if true
                      : GestureDetector(
                          onTap: _submitFeedback,
                          // clipBehavior: ,
                          child: Container(
                            height: 50,
                            width: 200,
                            decoration: BoxDecoration(
                              color: Colors.blue[200],
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                'Submit',
                                style: TextStyle(
                                  fontFamily: 'Google Sans',
                                  fontSize: 15,
                                  // color:
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                ),
                SizedBox(
                  height: height * 0.07,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
