import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_login_logout/CRUD/DisplayUser.dart';
import 'package:flutter/material.dart';
class AllUsers extends StatefulWidget {
  const AllUsers({super.key});

  @override
  State<AllUsers> createState() => _AllUsersState();
}

class _AllUsersState extends State<AllUsers> {

  List<QueryDocumentSnapshot<Map<String,dynamic>>>data=[];
  void loadData()async
  {
    FirebaseFirestore db =FirebaseFirestore.instance;
    QuerySnapshot<Map<String,dynamic>>data=await db.collection("students").get();
    this.data=data.docs;
    setState(() {
      
    });
  }
  @override
  void initState() {
    loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.blue,
        title: Text("Display Users",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: data.length,
            itemBuilder:(context,index)=>Card(
              child: ListTile(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DisplayUser(data[index].id)));
                },
                leading: CircleAvatar(backgroundColor: Colors.pink.shade400,child: Text("${data[index].get("name").toString().toUpperCase()[0]}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),)),
                isThreeLine: true,
                title: Text(data[index].get("name")),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data[index].get("gmail")??"No gmail")
                  ],
                ),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            )
        ),
      ),
    );
  }
}
