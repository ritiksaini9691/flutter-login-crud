import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:complete_login_logout/CRUD/AllUsers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  TextEditingController t3=new TextEditingController();
  void logout()
  {
    FirebaseAuth.instance.signOut();
  }
  
  bool pass=true;

  String gender="";

  List<String>course=["BCA","BBA","BA"];
  List<String>selectedCourse=[];

  List<String>cites=["","Bhopal","Indore","Ujjain"];
  String city="";

  void Add()
  {
    FirebaseFirestore db=FirebaseFirestore.instance;
    db.collection("students").add({
      "name":t1.text,
      "gmail":t2.text,
      "password":int.parse(t3.text),
      "gender":gender,
      "course":selectedCourse,
      "city":city,
    });
    t1.text="";
    t2.text="";
    t3.text="";
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.lightBlue.shade50,
        drawer: Drawer(
          child: Container(
            width: .infinity,
            height: .infinity,
            child: Column(
              children: [
                SizedBox(height: 15,),
                Text("Registration form",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
                ListTile(
                    title:TextButton.icon(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>AllUsers()));
                    },icon: Icon(Icons.slideshow), label: Text("Display Users Data"))
                ),ListTile(
                    title:TextButton.icon(onPressed: (){
                      logout();
                    },icon: Icon(Icons.logout), label: Text("Logout"))
                ),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.blue.shade700,
          title: Text("Home Screen",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: t1,decoration: InputDecoration(labelText: "Enter Name",border: OutlineInputBorder()),
                ),SizedBox(height: 5,),
                TextField(
                  controller: t2,decoration: InputDecoration(labelText: "Enter Gmail",border: OutlineInputBorder()),
                ),SizedBox(height: 3,),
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
                  title: Text("Male"),
                  value: "Male",
                  groupValue: gender,
                  onChanged: (value){
                    setState(() {
                      gender=value!;
                    });
                  },
                ),RadioListTile(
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
                    color: Colors.blue.shade800,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  width: 190,
                  height: 40,
                  child: TextButton(onPressed: (){
                    Add();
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
