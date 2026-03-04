import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_login_logout/CRUD/AllUsers.dart';
import 'package:complete_login_logout/CRUD/EditScreen.dart';
import 'package:flutter/material.dart';
class DisplayUser extends StatefulWidget {

  var id;
  DisplayUser(var id)
  {
    this.id=id;
  }

  @override
  State<DisplayUser> createState() => _DisplayUserState();
}

class _DisplayUserState extends State<DisplayUser> {

  String name="";
  String gmail="";
  String password="";
  String gender="";
  String course="";
  String city="";

  void loadData()async
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    DocumentSnapshot<Map<String,dynamic>>data=await db.collection("students").doc(widget.id).get();
    name=data.get("name");
    gmail=data.get("gmail");
    password=data.get("password").toString();
    gender=data.get("gender");
    course=data.get("course").toString();
    city=data.get("city");

    setState(() {

    });
  }
  @override
  void initState() {
    loadData();
    super.initState();
  }

  void Delete()async
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    await db.collection("students").doc(widget.id).delete();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Display User",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Table(
              children: [
                TableRow(
                    children: [
                      Text("Name",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${name}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),
                TableRow(
                    children: [
                      Text("Gmail",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${gmail}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),TableRow(
                    children: [
                      Text("Password",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${password}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),TableRow(
                    children: [
                      Text("Gender",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${gender}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),TableRow(
                    children: [
                      Text("Course",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${course}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),TableRow(
                    children: [
                      Text("City",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),),
                      Text("${city}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.grey.shade600),)
                    ]
                ),
              ],
            ),SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  width: 90,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: IconButton(onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>EditScreen(widget.id)));
                  }, icon: Icon(Icons.edit,size: 28,color: Colors.blue,)),
                ),
                Container(
                  width: 90,
                  height: 40,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: TextButton(onPressed: (){
                    Delete();
                    print("object");
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>AllUsers()));
                  }, child: Icon(Icons.delete_outline_outlined,size: 28,color: Colors.red,)),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
