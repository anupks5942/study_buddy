import 'package:flutter/material.dart';
import 'package:rgpv_ify/themes/theme.dart';
import 'subjects.dart';
import 'pyq_subjects.dart';
import 'package:collection/collection.dart';

List<String> path = [];

String FINAL_PATH = '';
// String FINAL_PATH1 = '';
String branch = '';

late Map<String, dynamic> data = {'name': '', 'url': ''};

Map<String, dynamic> pyqData = {};

List<Map<String, String>> selected_subject = []; // notes
List<Map<String, String>> pyq_subject = []; // pyq

Function eq = const ListEquality().equals;

String sem = '';

List<Map<String, String>> allSubjects() {
  // CE
  if (eq(path, ["Notes", "CE", "First"])) {
    return Notes_CE_First;
  } else if (eq(path, ["Notes", "CE", "Second"])) {
    return Notes_CE_Second;
  } else if (eq(path, ["Notes", "CE", "Third"])) {
    return Notes_CE_Third;
  } else if (eq(path, ["Notes", "CE", "Fourth"])) {
    return Notes_CE_Fourth;
  } else if (eq(path, ["Notes", "CE", "Fifth"])) {
    return Notes_CE_Fifth;
  } else if (eq(path, ["Notes", "CE", "Sixth"])) {
    return Notes_CE_Sixth;
  } else if (eq(path, ["Notes", "CE", "Seventh"])) {
    return Notes_CE_Seventh;
  } else if (eq(path, ["Notes", "CE", "Eigth"])) {
    return Notes_CE_Eigth;
  }

  // CSE
  else if (eq(path, ["Notes", "CSE", "First"])) {
    return Notes_CSE_First;
  } else if (eq(path, ["Notes", "CSE", "Second"])) {
    return Notes_CSE_Second;
  } else if (eq(path, ["Notes", "CSE", "Third"])) {
    return Notes_CSE_Third;
  } else if (eq(path, ["Notes", "CSE", "Fourth"])) {
    return Notes_CSE_Fourth;
  } else if (eq(path, ["Notes", "CSE", "Fifth"])) {
    return Notes_CSE_Fifth;
  } else if (eq(path, ["Notes", "CSE", "Sixth"])) {
    return Notes_CSE_Sixth;
  } else if (eq(path, ["Notes", "CSE", "Seventh"])) {
    return Notes_CSE_Seventh;
  } else if (eq(path, ["Notes", "CSE", "Eigth"])) {
    return Notes_CSE_Eigth;
  }

  // ECE
  else if (eq(path, ["Notes", "ECE", "First"])) {
    return Notes_ECE_First;
  } else if (eq(path, ["Notes", "ECE", "Second"])) {
    return Notes_ECE_Second;
  } else if (eq(path, ["Notes", "ECE", "Third"])) {
    return Notes_ECE_Third;
  } else if (eq(path, ["Notes", "ECE", "Fourth"])) {
    return Notes_ECE_Fourth;
  } else if (eq(path, ["Notes", "ECE", "Fifth"])) {
    return Notes_ECE_Fifth;
  } else if (eq(path, ["Notes", "ECE", "Sixth"])) {
    return Notes_ECE_Sixth;
  } else if (eq(path, ["Notes", "ECE", "Seventh"])) {
    return Notes_ECE_Seventh;
  } else if (eq(path, ["Notes", "ECE", "Eigth"])) {
    return Notes_ECE_Eigth;
  }

  // ME
  else if (eq(path, ["Notes", "ME", "First"])) {
    return Notes_ME_First;
  } else if (eq(path, ["Notes", "ME", "Second"])) {
    return Notes_ME_Second;
  } else if (eq(path, ["Notes", "ME", "Third"])) {
    return Notes_ME_Third;
  } else if (eq(path, ["Notes", "ME", "Fourth"])) {
    return Notes_ME_Fourth;
  } else if (eq(path, ["Notes", "ME", "Fifth"])) {
    return Notes_ME_Fifth;
  } else if (eq(path, ["Notes", "ME", "Sixth"])) {
    return Notes_ME_Sixth;
  } else if (eq(path, ["Notes", "ME", "Seventh"])) {
    return Notes_ME_Seventh;
  } else if (eq(path, ["Notes", "ME", "Eigth"])) {
    return Notes_ME_Eigth;
  } else {
    return [];
  }
}

void decideSubject() {
  selected_subject = allSubjects();
  print(selected_subject);
}

////////////////////////////////////////////////////////////// PYQ //////////////////////////////////////////////////////
List<Map<String, String>> pyqSubjects() {
  // AIML
  if (eq(path, ["PYQ", "AIML", "First"])) {
    return PYQ_AIML_First;
  } else if (eq(path, ["PYQ", "AIML", "Second"])) {
    return PYQ_AIML_Second;
  } else if (eq(path, ["PYQ", "AIML", "Third"])) {
    return PYQ_AIML_Third;
  } else if (eq(path, ["PYQ", "AIML", "Fourth"])) {
    return PYQ_AIML_Fourth;
  } else if (eq(path, ["PYQ", "AIML", "Fifth"])) {
    return PYQ_AIML_Fifth;
  } else if (eq(path, ["PYQ", "AIML", "Sixth"])) {
    return PYQ_AIML_Sixth;
  } else if (eq(path, ["PYQ", "AIML", "Seventh"])) {
    return PYQ_AIML_Seventh;
  } else if (eq(path, ["PYQ", "AIML", "Eigth"])) {
    return PYQ_AIML_Eigth;
  }

  // CE
  if (eq(path, ["PYQ", "CE", "First"])) {
    return PYQ_CE_First;
  } else if (eq(path, ["PYQ", "CE", "Second"])) {
    return PYQ_CE_Second;
  } else if (eq(path, ["PYQ", "CE", "Third"])) {
    return PYQ_CE_Third;
  } else if (eq(path, ["PYQ", "CE", "Fourth"])) {
    return PYQ_CE_Fourth;
  } else if (eq(path, ["PYQ", "CE", "Fifth"])) {
    return PYQ_CE_Fifth;
  } else if (eq(path, ["PYQ", "CE", "Sixth"])) {
    return PYQ_CE_Sixth;
  } else if (eq(path, ["PYQ", "CE", "Seventh"])) {
    return PYQ_CE_Seventh;
  } else if (eq(path, ["PYQ", "CE", "Eigth"])) {
    return PYQ_CE_Eigth;
  }

  // CSE
  else if (eq(path, ["PYQ", "CSE", "First"])) {
    return PYQ_CSE_First;
  } else if (eq(path, ["PYQ", "CSE", "Second"])) {
    return PYQ_CSE_Second;
  } else if (eq(path, ["PYQ", "CSE", "Third"])) {
    return PYQ_CSE_Third;
  } else if (eq(path, ["PYQ", "CSE", "Fourth"])) {
    return PYQ_CSE_Fourth;
  } else if (eq(path, ["PYQ", "CSE", "Fifth"])) {
    return PYQ_CSE_Fifth;
  } else if (eq(path, ["PYQ", "CSE", "Sixth"])) {
    return PYQ_CSE_Sixth;
  } else if (eq(path, ["PYQ", "CSE", "Seventh"])) {
    return PYQ_CSE_Seventh;
  } else if (eq(path, ["PYQ", "CSE", "Eigth"])) {
    return PYQ_CSE_Eigth;
  }

  // ECE
  else if (eq(path, ["PYQ", "ECE", "First"])) {
    return PYQ_ECE_First;
  } else if (eq(path, ["PYQ", "ECE", "Second"])) {
    return PYQ_ECE_Second;
  } else if (eq(path, ["PYQ", "ECE", "Third"])) {
    return PYQ_ECE_Third;
  } else if (eq(path, ["PYQ", "ECE", "Fourth"])) {
    return PYQ_ECE_Fourth;
  } else if (eq(path, ["PYQ", "ECE", "Fifth"])) {
    return PYQ_ECE_Fifth;
  } else if (eq(path, ["PYQ", "ECE", "Sixth"])) {
    return PYQ_ECE_Sixth;
  } else if (eq(path, ["PYQ", "ECE", "Seventh"])) {
    return PYQ_ECE_Seventh;
  } else if (eq(path, ["PYQ", "ECE", "Eigth"])) {
    return PYQ_ECE_Eigth;
  }

  // EE
  if (eq(path, ["PYQ", "EE", "First"])) {
    return PYQ_EE_First;
  } else if (eq(path, ["PYQ", "EE", "Second"])) {
    return PYQ_EE_Second;
  } else if (eq(path, ["PYQ", "EE", "Third"])) {
    return PYQ_EE_Third;
  } else if (eq(path, ["PYQ", "EE", "Fourth"])) {
    return PYQ_EE_Fourth;
  } else if (eq(path, ["PYQ", "EE", "Fifth"])) {
    return PYQ_EE_Fifth;
  } else if (eq(path, ["PYQ", "EE", "Sixth"])) {
    return PYQ_EE_Sixth;
  } else if (eq(path, ["PYQ", "EE", "Seventh"])) {
    return PYQ_EE_Seventh;
  } else if (eq(path, ["PYQ", "EE", "Eigth"])) {
    return PYQ_EE_Eigth;
  }

  // IOT
  if (eq(path, ["PYQ", "IOT", "First"])) {
    return PYQ_IOT_First;
  } else if (eq(path, ["PYQ", "IOT", "Second"])) {
    return PYQ_IOT_Second;
  } else if (eq(path, ["PYQ", "IOT", "Third"])) {
    return PYQ_IOT_Third;
  } else if (eq(path, ["PYQ", "IOT", "Fourth"])) {
    return PYQ_IOT_Fourth;
  } else if (eq(path, ["PYQ", "IOT", "Fifth"])) {
    return PYQ_IOT_Fifth;
  } else if (eq(path, ["PYQ", "IOT", "Sixth"])) {
    return PYQ_IOT_Sixth;
  } else if (eq(path, ["PYQ", "IOT", "Seventh"])) {
    return PYQ_IOT_Seventh;
  } else if (eq(path, ["PYQ", "IOT", "Eigth"])) {
    return PYQ_IOT_Eigth;
  }

  // ME
  else if (eq(path, ["PYQ", "ME", "First"])) {
    return PYQ_ME_First;
  } else if (eq(path, ["PYQ", "ME", "Second"])) {
    return PYQ_ME_Second;
  } else if (eq(path, ["PYQ", "ME", "Third"])) {
    return PYQ_ME_Third;
  } else if (eq(path, ["PYQ", "ME", "Fourth"])) {
    return PYQ_ME_Fourth;
  } else if (eq(path, ["PYQ", "ME", "Fifth"])) {
    return PYQ_ME_Fifth;
  } else if (eq(path, ["PYQ", "ME", "Sixth"])) {
    return PYQ_ME_Sixth;
  } else if (eq(path, ["PYQ", "ME", "Seventh"])) {
    return PYQ_ME_Seventh;
  } else if (eq(path, ["PYQ", "ME", "Eigth"])) {
    return PYQ_ME_Eigth;
  } else {
    return [];
  }
}

void decide_PYQ_Subject() {
  pyq_subject = pyqSubjects();
  print(pyq_subject);
}

double calculateFontSize(double screenWidth) {
  // Define your desired scale factor
  final scaleFactor = 0.04;
  return screenWidth * scaleFactor;
}

double calculateFontSizeForBranch(double screenWidth) {
  // Define your desired scale factor
  final scaleFactor = 0.04;
  return screenWidth * scaleFactor;
}

double calculateFontSizeForSubject(double screenWidth) {
  // Define your desired scale factor
  final scaleFactor = 0.04;
  return screenWidth * scaleFactor;
}

double calculateFontSizeForCode(double screenWidth) {
  // Define your desired scale factor
  final scaleFactor = 0.06;
  return screenWidth * scaleFactor;
}

bool AIjune = false, AInov = false, M2 = false;
bool theme = true;

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      // theme = false;
      themeData = darkMode;
    } else {
      // theme = true;
      themeData = lightMode;
    }
  }
}
