// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
//
// class FetchData extends StatefulWidget {
//   const FetchData({super.key});
//
//   @override
//   State<FetchData> createState() => _FetchDataState();
// }
//
// class _FetchDataState extends State<FetchData> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           StreamBuilder(stream: FirebaseFirestore.instance.collection('userData').snapshots(),
//               builder: (context,snapshots){
//             return SizedBox(
//               child: ListView.builder(
//                 itemCount: snapshots.data!.docs.length,
//                   itemBuilder: (context,index){
//                   return ListTile(
//                     title: Text(snapshots.data!.docs[index]['lastname']),
//                   );
//                   }),
//             );
//               }),
//         ],
//       ),
//     );
//   }
// }











import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FetchData extends StatefulWidget {
  const FetchData({super.key});

  @override
  State<FetchData> createState() => _FetchDataState();
}

class _FetchDataState extends State<FetchData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.grey,
          title: const Text("Fetch Data")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('userData').snapshots(),
        builder: (context, snapshots) {
          if (snapshots.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshots.hasData || snapshots.data!.docs.isEmpty) {
            return const Center(child: Text("No Data Found"));
          }

          return ListView.builder(
            itemCount: snapshots.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshots.data!.docs[index];
              return ListTile(
                title: Column(
                  children: [
                    Text(doc['firstname'] ?? 'No Last Name'),
                    Text(doc['lastname'] ?? 'No Last Name'),
                    Text(doc['email'] ?? 'No email'),
                    Text(doc['password'] ?? 'No ----'),
                    Text(doc['confirmpassword'] ?? 'No ----'),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
