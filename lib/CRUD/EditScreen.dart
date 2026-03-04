import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_login_logout/CRUD/AllUsers.dart';
import 'package:complete_login_logout/CRUD/DisplayUser.dart';
import 'package:flutter/material.dart';
class EditScreen extends StatefulWidget {

  var id;
  EditScreen(var id)
  {
    this.id=id;
  }

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  TextEditingController t3=new TextEditingController();

  bool pass=true;

  String gender="";

  List<String>course=["BCA","BBA","BA"];
  List<String>selectedCourse=[];

  List<String>cites=["","Bhopal","Indore","Ujjain"];
  String city="";

  void loadData()async
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    DocumentSnapshot<Map<String,dynamic>>data=await db.collection("students").doc(widget.id).get();
    t1.text=data.get("name");
    t2.text=data.get("gmail");
    t3.text=data.get("password").toString();
    gender=data.get("gender").toString();
    for(dynamic item in data.get("course"))
      {
        selectedCourse.add(item.toString());
      }
    city=data.get("city");
    setState(() {

    });
  }
  @override
  void initState() {
    loadData();
    super.initState();
  }


  void Edit()
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    db.collection("students").doc(widget.id).update({
      "name":t1.text,
      "gmail":t2.text,
      "password":t3.text,
      "gender":gender,
      "course":selectedCourse,
      "city":city,
    });
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.blue.shade50,
          appBar: AppBar(
            backgroundColor: Colors.blue.shade800,
            title: Text("Edit Screen",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  TextField(
                    controller: t1,decoration: InputDecoration(labelText: "Enter Name",border: OutlineInputBorder()),
                  ),SizedBox(height: 6,),
                  TextField(
                    controller: t2,decoration: InputDecoration(labelText: "Enter Gmail",border: OutlineInputBorder()),
                  ),SizedBox(height: 6,),
                  TextField(
                    obscureText: pass,
                    controller: t3,decoration: InputDecoration(labelText: "Enter Password",suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      pass=!pass;
                    });
                  }, icon: pass?Icon(Icons.visibility):Icon(Icons.visibility_off)),border: OutlineInputBorder()),
                  ),
                  SizedBox(height: 3,),
                  Text("Select Your Gender",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                  RadioListTile(
                    selected: gender=="Male"?true:false,
                    title: Text("Male"),
                    value: "Male",
                    groupValue: gender,
                    onChanged: (value){
                      setState(() {
                        gender=value!;
                      });
                    },
                  ),RadioListTile(
                    selected: gender=="Female"?true:false,
                    title: Text("Female"),
                    value: "Female",
                    groupValue: gender,
                    onChanged: (value){
                      setState(() {
                        gender=value!;
                      });
                    },
                  ),
                  Text("Select Your Course",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                  for(String item in course)
                    CheckboxListTile(
                        title: Text(item),
                        value: selectedCourse.contains(item),
                        onChanged: (value){
                          if(value==true)
                          {
                            selectedCourse.add(item);
                          }
                          else
                          {
                            selectedCourse.remove(item);
                          }
                          setState(() {

                          });
                        }
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Select Your City",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                      SizedBox(width: 20,),
                      DropdownButton(
                          value: city,
                          onChanged: (value){
                            setState(() {
                              city=value!;
                            });
                          },items: cites.map((item)=>DropdownMenuItem<String>(
                          value: item,
                          child: Text(item)
                      )).toList()
                      ),
                    ],
                  ),
                  SizedBox(height: 12,),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12)
                    ),
                    width: 190,
                    height: 40,
                    child: TextButton(onPressed: (){
                      Edit();
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DisplayUser(widget.id)));
                      print("Added!");
                    }, child: Text("Save User",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.white),)),
                  ),
                  SizedBox(height: 12,),
                ],
              ),
            ),
          )
      ),
    );
  }
}
