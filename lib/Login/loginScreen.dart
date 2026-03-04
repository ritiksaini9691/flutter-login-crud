import 'package:complete_login_logout/Login/CreateAccount.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController t1=new TextEditingController();
  TextEditingController t2=new TextEditingController();

  void login() {
    try {
      FirebaseAuth.instance.signInWithEmailAndPassword(
          email: t1.text, password: t2.text);
    }
    catch (FirebaseAuthException)
    {
      FirebaseAuthException.toString();
    }
  }

  bool pass=true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: Column(
            children: [
      
              Expanded(
                  flex: 2,
                  child: Container(
                    width: .infinity,
                    height: .infinity,
                    color: Colors.white,
                    child: Stack(
                      children: [
                        Container(
                          width: .infinity,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade900,
                            borderRadius: BorderRadius.only(bottomRight: Radius.circular(100)),
                          ),child: Center(
                          child: Column(
                            mainAxisAlignment: .center,
                            children: [
                              Text("Welcome",style: TextStyle(fontSize: 65,fontWeight: FontWeight.bold,color: Colors.white),),
                              Text("To Login",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 50),)
                            ],
                          ),),
                          //child: Center(child: Image.asset("images/undraw_heavy-box_ofui.png",width: 200,)),
                        )
                      ],
                    )
                  )
              ),
              Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.blue.shade900,
                    child: Stack(
                      children: [
                        Container(
                          width: .infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(100))
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: 70,),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  width: 400,
                                  child: Container(
                                    color: Colors.grey.shade100,
                                    child: TextField(
                                      controller: t1,decoration: InputDecoration(hintText: "Enter user email",prefixIcon: Icon(Icons.email_outlined,color: Colors.blue,fontWeight: FontWeight.bold,),border: OutlineInputBorder()
                                    ),
                                    ),
                                  ),
                                ),
                              ), SizedBox(height: 13,),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  width: 400,
                                    child: Container(
                                      color: Colors.grey.shade100,
                                      child: TextField(
                                        obscureText: pass,
                                          controller: t2,decoration: InputDecoration(hintText: "Enter user password",prefixIcon: Icon(Icons.password_outlined,color: Colors.blue,),border: OutlineInputBorder(),
                                          suffixIcon: IconButton(onPressed: (){
                                          setState(() {
                                            pass=!pass;
                                          });
                                        }, icon: pass?Icon(Icons.visibility):Icon(Icons.visibility_off))
                                      ),
                                      ),
                                    ),
                                ),
                              ),SizedBox(height: 20,),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  width: 400,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius:BorderRadius.circular(12),
                                    color: Colors.blue.shade900,
                                  ),
                                  child: TextButton(onPressed: (){
                                    login();
                                    print("Login");
                                  }, child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)),
                                ),
                              ),SizedBox(height: 20,),
                              Row(
                                mainAxisAlignment: .end,
                                children: [
                                  Container(
                                    child: TextButton(onPressed: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                                    }, child: Text("Create Account",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.blue.shade500),)),
                                  ),SizedBox(width: 50,)
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
              ),
            ],
          )
      ),
    );
  }
}

