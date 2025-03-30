import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
      title: 'Firestore Documents Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: NotiScreen(),
    );
  }
}

class NotiScreen extends StatelessWidget {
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
        toolbarHeight: height * 0.07,
        centerTitle: true,
        backgroundColor:
            Provider.of<ThemeProvider>(context).themeData == lightMode
                ? Colors.grey[100]
                : Colors.grey[900],
        title: Text(
          'Notifications',
          style: TextStyle(
            color: Provider.of<ThemeProvider>(context).themeData != lightMode
                ? Colors.grey[100]
                : Colors.grey[900],
            fontSize: 25,
            // fontWeight: FontWeight.w600,
            fontFamily: 'Google Sans',
          ),
        ),
      ),
      backgroundColor:
          Provider.of<ThemeProvider>(context).themeData == lightMode
              ? Colors.grey[100]
              : Colors.grey[900],
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('notification')
            .orderBy('serial', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else {
            List<DocumentSnapshot> documents = snapshot.data!.docs;
            return ListView.builder(
              itemCount: documents.length,
              itemBuilder: (context, index) {
                DocumentSnapshot document = documents[index];
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                return Container(
                  // width: 200,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 1,
                        color: Provider.of<ThemeProvider>(context).themeData !=
                                lightMode
                            ? Colors.grey.shade500
                            : Colors.grey.shade300,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: ListTile(
                      title: Text(
                        data['title'],
                        style: TextStyle(
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w500,
                          color:
                              Provider.of<ThemeProvider>(context).themeData !=
                                      lightMode
                                  ? Colors.white
                                  : Colors.black,
                          fontFamily: 'Google Sans',
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5.0),
                        child: Text(
                          data['info'],
                          style: TextStyle(
                            fontSize: width * 0.04,
                            // fontWeight: FontWeight.w600,
                            color:
                                Provider.of<ThemeProvider>(context).themeData !=
                                        lightMode
                                    ? Colors.grey[500]
                                    : Colors.grey.shade700,
                            fontFamily: 'Google Sans',
                          ),
                        ),
                      ),
                      trailing: Text(
                        data['date'],
                        style: TextStyle(
                          fontSize: width * 0.025,
                          color:
                              Provider.of<ThemeProvider>(context).themeData !=
                                      lightMode
                                  ? Colors.grey[300]
                                  : Color.fromARGB(255, 19, 19, 20),
                          fontFamily: 'Google Sans',
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
