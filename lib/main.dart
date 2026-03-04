import 'package:complete_login_logout/CRUD/AddScreen.dart';
import 'package:complete_login_logout/Login/InvalidScreen.dart';
import 'package:complete_login_logout/Login/loginScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
void main()async
{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyBkec_jWtdQFJyxXJJUER_WbXWcH9RF3hs",
        appId: "1:902827063660:android:2465498aff4ccc95715b49",
        messagingSenderId: "902827063660",
        projectId: "student-firebase-56977",
    )
  );
  runApp(Home());
}
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context,snapshot){
            if(snapshot.hasData)
            {
              return HomeScreen();
            }
            // else
            //   {
            //     return InvalidScreen();
            //   }
            else if(snapshot.hasError)
            {
              return InvalidScreen();
            }
            else
            {
              return LoginScreen();
            }
          }
      ),
    );
  }
}
