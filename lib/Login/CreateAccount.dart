import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {

  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();
  
  bool pass=true;
  
  UserCredential? userCredential;
  void SingUp()async
  {
    try
        {
          FirebaseAuth db=FirebaseAuth.instance;
          userCredential=await db.createUserWithEmailAndPassword(email: t1.text, password: t2.text);
          await userCredential!.user!.sendEmailVerification();
          await FirebaseAuth.instance.currentUser!.reload();
        }
    catch (FirebaseException)
        {
          FirebaseException.toString();
        }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: .center,
            mainAxisAlignment: .start,
            children: [
              Icon(Icons.person_add_alt,size: 200,color: Colors.blue.shade900,),
              Text("Create Account",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.black87),),
              Text("welcome! Please enter your",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,color: Colors.grey.shade700),),
              Text("detail to create an account",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.grey.shade700),),
              SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 480,
                  color: Colors.grey.shade100,
                  child: TextField(controller: t1,decoration: InputDecoration(hintText: "User email", hintStyle: TextStyle(color: Colors.black87,fontSize: 17), prefixIcon: Icon(Icons.email_outlined,color: Colors.blue.shade900,fontWeight: FontWeight.bold,),border: OutlineInputBorder()),),
                ),
              ),
              SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 480,
                  color: Colors.grey.shade100,
                  child: TextField(
                    obscureText: pass,
                    controller: t2,decoration: InputDecoration(hintText: "User password",
                      suffixIcon: IconButton(onPressed: (){
                        pass=!pass;
                        setState(() {

                        });
                      }, icon: pass?Icon(Icons.visibility):Icon(Icons.visibility_off)),
                      hintStyle: TextStyle(fontSize: 17,color: Colors.black),
                      prefixIcon: Icon(Icons.lock,color: Colors.blue.shade900,fontWeight: FontWeight.bold,),border: OutlineInputBorder()
                  ),
                  ),
                ),
              ),
              SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade900,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: TextButton(onPressed: (){
                    SingUp();
                    print("CREATE");
                  }, child: Text("CREATE",style: TextStyle(color: Colors.white,fontSize: 20),)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
