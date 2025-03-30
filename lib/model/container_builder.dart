import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';

class Modelbuild {
  String title;
  String subtitle;
  Widget? img;
  Modelbuild(this.title, this.subtitle, this.img);
}

List<Modelbuild> model = modeldata
    .map(
      (item) => Modelbuild(
        item['title'].toString(),
        item['subtitle'].toString(),
        item['img'] as Widget,
      ),
    )
    .toList();

var modeldata = [
  {
    "title": "Notes",
    "subtitle": "Notes of all Subject of all semesters.",
    // "img": Lottie.network("https://lottie.host/7124bb9d-b1e5-4543-a965-8c1d98a9e50a/xSWCsYrImZ.json")
    "img": Lottie.network(
      "https://lottie.host/a9965c64-8c16-4495-bbcd-b96b8b5be6ec/JzIJIxNy2k.json",
    )
  },
  {
    "title": "Syllabus",
    "subtitle": "Subject-wise syllabus of all semesters ",
    "img": Lottie.network(
        "https://lottie.host/45f00316-59b4-43e4-ad67-bc5da54658a7/N9ExwIj6AZ.json")
  },
  {
    "title": "PYQ",
    "subtitle": "PYQs of all subjects yearwise",
    "img": Lottie.network(
        "https://lottie.host/d311acf3-853f-44e0-bf9e-f9ac5d5117f9/zKReGUVoD6.json")
  }
];
